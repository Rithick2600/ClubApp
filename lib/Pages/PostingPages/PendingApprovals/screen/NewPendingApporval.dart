// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, unnecessary_string_interpolations

import 'package:clubapp/Constant/Encription.dart';
import 'package:clubapp/Pages/PostingPages/PendingApprovals/widgets/MemberDetailsPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/ScreenSpace.dart';
import '../../../../Constant/padings.dart';
import '../../../../Controllers/CreationController/PendingAproval.dart';
import '../../../../Widgets/SubscriptionTab.dart';
import '../../../Members/widgets/ContactWidgets.dart';
import '../../../Members/widgets/SearchwidgetsMem.dart';
import '../widgets/ProfileApproval.dart';

class PendingRecjAproval extends StatefulWidget {
  const PendingRecjAproval({
    super.key,
    required this.titles,
    // required this.pendingMembers,
    // required this.rejectedMembers,
  });
  final String titles;
  // final List<GetAllMembers> pendingMembers;
  // final List<GetAllMembers> rejectedMembers;

  @override
  State<PendingRecjAproval> createState() => _PendingRecjAprovalState();
}

class _PendingRecjAprovalState extends State<PendingRecjAproval>
    with TickerProviderStateMixin {
  TabController? controller;
  EncryptData encryptData = new EncryptData();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PendingAprovalCon>().init();
    });
    controller = new TabController(vsync: this, length: 4, initialIndex: 0);
  }

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Pending'),
    Tab(text: 'Approved'),
    Tab(text: 'Rejected'),
    Tab(text: 'InActive'),
  ];

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarSubs(widget.titles, theme, context,
            controller: controller, myTabs: myTabs),
        body: (context.watch<PendingAprovalCon>().apicalled == 0)
            ? Center(child: CircularProgressIndicator())
            : TabBarView(
                controller: controller,
                children: [
                  PendingApprovals(
                      theme: theme,
                      textEditingController: 
                      context.read<PendingAprovalCon>().textEditingController1),
                  ApprovedWidget(
                      theme: theme,
                      textEditingController: 
                      context.read<PendingAprovalCon>().textEditingController2),
                  Rejected(
                      theme: theme,
                      textEditingController: 
                      context.read<PendingAprovalCon>().textEditingController3),
                  InactiveApprovals(
                      theme: theme,
                      textEditingController: 
                      context.read<PendingAprovalCon>().textEditingController4)
                ],
              ));
  }
}

class ApprovedWidget extends StatelessWidget {
  const ApprovedWidget({
    super.key,
    required this.theme,
    required this.textEditingController,
  });

  final ThemeData theme;
  final TextEditingController textEditingController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context),
      padding: Paddings.padding2(context),
      child: context.watch<PendingAprovalCon>().approvedMemMsg.isNotEmpty
          ? Center(
              child: Text(context.watch<PendingAprovalCon>().approvedMemMsg),
            )
          : Column(
              children: [
                SearchWidgetMember(
                    theme: theme,
                    cont: textEditingController,
                    filter:
                        context.watch<PendingAprovalCon>().filterApprovedList),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.01,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: context
                        .read<PendingAprovalCon>()
                        .filterapprovedMembers
                        .length,
                    itemBuilder: (BuildContext context, int index) {
                      final contact = context
                          .read<PendingAprovalCon>()
                          .filterapprovedMembers[index];
                      return ContactPage(contact, callback: () {
                        // context.read<PendingAprovalCon>().mapData(context
                        //     .read<PendingAprovalCon>()
                        //     .filterapprovedMembers[index]);

                        Get.to(() => MemberDetailsPage(
                            title: 'Details', members: contact));
                        // Get.to(BodyWidgetProfileDetails(
                        //   isrejectScrn: true,
                        //   theme: theme,
                        //   titles: 'Approved approvals',
                        //   urlImg: context
                        //       .read<PendingAprovalCon>()
                        //       .filterapprovedMembers[index]
                        //       .profilePicUrl,
                        //   regno: context
                        //       .read<PendingAprovalCon>()
                        //       .filterapprovedMembers[index]
                        //       .id,
                        // ));
                      });
                    },
                  ),
                )
              ],
            ),
    );
  }
}

class Rejected extends StatelessWidget {
  const Rejected({
    super.key,
    required this.theme,
    required this.textEditingController,
  });

  final ThemeData theme;
  final TextEditingController textEditingController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context),
      padding: Paddings.padding2(context),
      child: context.watch<PendingAprovalCon>().rejectedMsg.isNotEmpty
          ? Center(
              child: Text(context.watch<PendingAprovalCon>().rejectedMsg),
            )
          : Column(
              children: [
                SearchWidgetMember(
                    theme: theme,
                    cont: textEditingController,
                    filter: context.watch<PendingAprovalCon>().filterListReject),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.01,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: context
                        .read<PendingAprovalCon>()
                        .filterRejectedAllMembers
                        .length,
                    itemBuilder: (BuildContext context, int index) {
                      final contact = context
                          .read<PendingAprovalCon>()
                          .filterRejectedAllMembers[index];
                      return ContactPage(contact, callback: () {
                        Get.to(() => MemberDetailsPage(
                            title: 'Details', members: contact));
                        // context.read<PendingAprovalCon>().mapData(context
                        //     .read<PendingAprovalCon>()
                        //     .filterRejectedAllMembers[index]);
                        // Get.to(BodyWidgetProfileDetails(
                        //   isrejectScrn: true,
                        //   theme: theme,
                        //   titles: 'Pending approvals',
                        //   urlImg: context
                        //       .read<PendingAprovalCon>()
                        //       .filterRejectedAllMembers[index]
                        //       .profilePicUrl,
                        //   regno: context
                        //       .read<PendingAprovalCon>()
                        //       .filterRejectedAllMembers[index]
                        //       .id,
                        // ));
                      });
                    },
                  ),
                )
              ],
            ),
    );
  }
}

class PendingApprovals extends StatelessWidget {
  const PendingApprovals({
    super.key,
    required this.theme,
    required this.textEditingController,
  });

  final ThemeData theme;
  final TextEditingController textEditingController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context),
      padding: Paddings.padding2(context),
      child: context.watch<PendingAprovalCon>().approvalsMsg.isNotEmpty
          ? Center(
              child: Text(context.watch<PendingAprovalCon>().approvalsMsg),
            )
          : Column(
              children: [
                SearchWidgetMember(
                    theme: theme,
                    cont: textEditingController,
                    filter: context.read<PendingAprovalCon>().filterList),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.01,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: context
                        .watch<PendingAprovalCon>()
                        .filterallMembers
                        .length,
                    itemBuilder: (BuildContext context, int index) {
                      final contact = context
                          .read<PendingAprovalCon>()
                          .filterallMembers[index];
                      return ContactPage(contact, callback: () {
                        Get.to(() => MemberDetailsPage(
                            title: 'Details', members: contact, btnshow: true));
                        // context.read<PendingAprovalCon>().mapData(context
                        //     .read<PendingAprovalCon>()
                        //     .filterallMembers[index]);
                        //     Get.to(
                        //       MemberDetailsPage(
                        //       title: 'Details',
                        //       members: context
                        //     .read<PendingAprovalCon>()
                        //     .filterallMembers[index]));
                        // Get.to(BodyWidgetProfileDetails(
                        //   theme: theme,
                        //   titles: 'Pending approvals',
                        //   urlImg: context
                        //       .read<PendingAprovalCon>()
                        //       .filterallMembers[index]
                        //       .profilePicUrl,
                        //   regno: context
                        //       .read<PendingAprovalCon>()
                        //       .filterallMembers[index]
                        //       .id,
                        // ));
                      });
                    },
                  ),
                )
              ],
            ),
    );
  }
}

class InactiveApprovals extends StatelessWidget {
  const InactiveApprovals({
    super.key,
    required this.theme,
    required this.textEditingController,
  });

  final ThemeData theme;
  final TextEditingController textEditingController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context),
      padding: Paddings.padding2(context),
      child: context.watch<PendingAprovalCon>().inactiveMemMsg.isNotEmpty
          ? Center(
              child: Text(context.watch<PendingAprovalCon>().inactiveMemMsg),
            )
          : Column(
              children: [
                SearchWidgetMember(
                    theme: theme,
                    cont: textEditingController,
                    filter: context.read<PendingAprovalCon>().filterListInActive),
                SizedBox(
                  height: ScreenSpace.bodyheight(context) * 0.01,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: context
                        .watch<PendingAprovalCon>()
                        .filterinactiveMembers
                        .length,
                    itemBuilder: (BuildContext context, int index) {
                      final contact = context
                          .read<PendingAprovalCon>()
                          .filterinactiveMembers[index];
                      return ContactPage(contact, callback: () {
                        Get.to(() => MemberDetailsPage(
                            title: 'Details', members: contact, active: true));
                      });
                    },
                  ),
                )
              ],
            ),
    );
  }
}
