// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/Dashboardcontroller.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.title});
  final String title;
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      
    });
  }

  
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
        appBar: appbarNew(
         widget.title,
          theme,
          context,
        ),
        body: Container(
          padding: const EdgeInsets.all(8.0),
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          child: Column(
            children: [
              SearchWidgetMember(
                  theme: theme,
                  cont: textEditingController,
                  filter: context.read<DashboardCon>().filterList,
                  widget: 
                 InkWell(
                        onTap: () {
                          context.read<DashboardCon>().deleteAllNotifications();
                        },
                    child: Container(
                      alignment: Alignment.center,
                      width: ScreenSpace.width(context)*0.2,
                     // color: Colors.red,
                      child: Text('Clear all',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.red
                      ),
                      )),
                  )
                  // IconButton(onPressed: (){
                  // 
                  // }, icon: Icon(Icons.delete,color: Colors.red,)),
                  ),
              SizedBox(
                height: ScreenSpace.bodyheight(context) * 0.01,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount:  context.watch<DashboardCon>().filterNotifications.length,
                  //physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: (){
                         context.read<DashboardCon>().navigateScreen(
                          context.read<DashboardCon>().filterNotifications[index].docEntry!,
                         context.read<DashboardCon>().filterNotifications[index].naviScn,
                         context);
                          context.read<DashboardCon>().setSeenTime(   context.read<DashboardCon>().notifications[index].docEntry!);
                      },
                      child: Container(
                        // margin: const EdgeInsets.only(bottom:10.0),
                        padding: EdgeInsets.symmetric(
                            vertical: ScreenSpace.bodyheight(context) * 0.01,
                            horizontal: ScreenSpace.width(context) * 0.01),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10.0)),
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                        alignment: Alignment.center,
                                        width: ScreenSpace.bodyheight(context) *
                                            0.06,
                                        height: ScreenSpace.bodyheight(context) *
                                            0.06,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.grey[200]),
                                        padding: EdgeInsets.all(10),
                                        child: Center(
                                          child: Icon(
                                            Icons.notifications,
                                            color: theme.primaryColor,
                                            size:
                                                ScreenSpace.bodyheight(context) *
                                                    0.04,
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
                                   Container(
                                  width: ScreenSpace.width(context)*0.7,
                                  child: Text(
                                    context.read<DashboardCon>().filterNotifications[index].titile!,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.01),
                                Container(
                                  width: ScreenSpace.width(context)*0.7,
                                  child: Text(
                                    context.read<DashboardCon>().filterNotifications[index].description,
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(color: Colors.grey),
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
                  },
                ),
              )
            ],
          ),
        ));
  }
}
