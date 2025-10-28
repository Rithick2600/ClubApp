// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:clubapp/Pages/Members/widgets/MemberDetailsPage.dart';
import 'package:clubapp/Pages/Members/widgets/NewContactPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import '../widgets/SearchwidgetsMem.dart';

class Members extends StatefulWidget {
  const Members({super.key, required this.titles});
  final String titles;
  @override
  State<Members> createState() => _MembersState();
}

class _MembersState extends State<Members> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MembersCon>().init();
    });
  }

  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        // backgroundColor: Colors.grey[200],
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ), //() { }
        body: context.watch<MembersCon>().allMembers.isEmpty
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                width: ScreenSpace.width(context),
                height: ScreenSpace.bodyheight(context),
                padding: Paddings.padding2(context),
                child: Column(
                  children: [
                    SearchWidgetMember(
                        theme: theme,
                        cont: textEditingController,
                        filter: context.read<MembersCon>().filterList),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () {
                          return context
                              .read<MembersCon>()
                              .swipeRefreshIndiactor();
                        },
                        child: ListView.builder(
                          itemCount: context
                              .read<MembersCon>()
                              .filterallMembers
                              .length,  
                          itemBuilder: (BuildContext context, int index) {
                            final contact = context
                                .read<MembersCon>()
                                .filterallMembers[index];
                            return 
                            NewContactPag
                            //ContactPage
                            (contact, callback: () {
                              if(UserDetails.designationId == 6){
                                 context.read<MembersCon>().mapData(context
                                  .read<MembersCon>()
                                  .filterallMembers[index]);
                                 Get.to(
                                MemberDetailsPage2(
                                  title: "Member Details", members: contact)
                              //   BodyWidgetProfileDetails(
                              //   theme: theme,
                              //   titles: 'Members',
                              //   urlimg: context
                              //       .read<MembersCon>()
                              //       .filterallMembers[index]
                              //       .profilePicUrl,
                              //       memberID:contact
                              // )
                              );
                              }
                             
                             
                            }, deleteOption: true);
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ));
  }
}
