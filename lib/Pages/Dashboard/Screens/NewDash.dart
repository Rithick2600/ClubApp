// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sort_child_properties_last

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/dynamic_link_helper.dart';
import 'package:clubapp/Controllers/FundPCont.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/FundModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/Dashboardcontroller.dart';
import '../../../DB/DBModel/NoticationModel.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../NewFundRaising/New Fund Screen/TabFundRaising.dart';
import '../widgets/CardDash.dart';

class NewDash extends StatefulWidget {
  const NewDash({super.key});

  @override
  State<NewDash> createState() => NewDashState();
}

class NewDashState extends State<NewDash> {
  // static String linkFundid = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      context.read<DashboardCon>().init();
      await DynamicLinkHelper.receiveFundIdLink(context).then((value) async {
        // await context.read<FunRsPCont>().restetAll();
        // if (linkFundid != '') {
        //   await Future.delayed(Duration(seconds: 2));
        //   FundByPidm? post =
        //       await context.read<FunRsPCont>().getListDetails(linkFundid);
        //   if (post != null) {
        //     context
        //         .read<FunRsPCont>()
        //         .gotoFPDetailsPage(post, post.isActive)
        //         .then((value) {
        //       setState(() {
        //         linkFundid = '';
        //       });
        //     });
        //   }
        // }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        backgroundColor: Colors.white,
        //Colors.grey[200],
        appBar: appbarNew(
          "Dashboard",
          theme,
          context,
        ),
        body: context.watch<DashboardCon>().dash == null
            ? Center(child: CircularProgressIndicator())
            : LayoutBuilder(
                builder: (context, constraints) => RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<DashboardCon>()
                          .swipeRefreshIndiactor();
                    },
                    child: Container(
                      width: ScreenSpace.width(context),
                      height: ScreenSpace.bodyheight(context),
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: SingleChildScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          child: Column(
                            children: [
                              Container(
                                child: GridView.builder(
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 8,
                                    ),
                                    itemCount: context
                                        .read<DashboardCon>()
                                        .values2
                                        .length,
                                    shrinkWrap: true,
                                    physics: const ScrollPhysics(),
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    primary: false,
                                    itemBuilder: (context, index) {
                                      final category = context
                                          .read<DashboardCon>()
                                          .values2[index];
                                      return CardDash(
                                          theme: theme, category: category);
                                    }),
                              ),
                              SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.02,
                              ),
                              context
                                          .read<DashboardCon>()
                                          .notifications
                                          .length >
                                      0
                                  ? Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      width: ScreenSpace.width(context),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Recent Updates",
                                            style: theme.textTheme.bodyLarge
                                                ?.copyWith(
                                                    color: theme.primaryColor),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Get.toNamed(
                                                  RoutesName.notifications);
                                            },
                                            child: Text(
                                              "View all",
                                              style: theme.textTheme.bodyLarge
                                                  ?.copyWith(
                                                      color:
                                                          theme.primaryColor),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : SizedBox(),
                              SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.01,
                              ),
                              ListView.builder(
                                itemCount: context
                                            .read<DashboardCon>()
                                            .notifications
                                            .length >
                                        3
                                    ? 3
                                    : context
                                        .read<DashboardCon>()
                                        .notifications
                                        .length,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  final notifyData = context
                                      .read<DashboardCon>()
                                      .notifications[index];
                                  return NotifyDash(
                                    theme: theme,
                                    notifyData: notifyData,
                                  );
                                },
                              )
                            ],
                          )),
                    ))));
  }
}

class NotifyDash extends StatelessWidget {
  const NotifyDash({super.key, required this.theme, required this.notifyData});

  final ThemeData theme;
  final NotificationModel notifyData;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print(notifyData.docEntry);
        context
            .read<DashboardCon>()
            .navigateScreen(notifyData.docEntry!, notifyData.naviScn, context);
        context.read<DashboardCon>().setSeenTime(notifyData.docEntry!);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0),
        padding: EdgeInsets.symmetric(
            vertical: ScreenSpace.bodyheight(context) * 0.01,
            horizontal: ScreenSpace.width(context) * 0.01),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          //color: theme.cardColor,
        ),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                        alignment: Alignment.center,
                        width: ScreenSpace.bodyheight(context) * 0.065,
                        height: ScreenSpace.bodyheight(context) * 0.07,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: Colors.grey[200]),
                        padding: EdgeInsets.all(10),
                        child: Center(
                          child: Icon(
                            Icons.notifications,
                            color: theme.primaryColor,
                            size: ScreenSpace.bodyheight(context) * 0.04,
                          ),
                        )),
                  ],
                ),
              ],
            ),
            SizedBox(width: ScreenSpace.width(context) * 0.06),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notifyData.titile!,
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                Container(
                  width: ScreenSpace.width(context) * 0.71,
                  child: Text(
                    notifyData.description,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: Colors.grey),
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
