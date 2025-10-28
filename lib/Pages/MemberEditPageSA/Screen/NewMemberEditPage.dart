// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, unnecessary_string_interpolations

import 'package:clubapp/Constant/Encription.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/ScreenSpace.dart';
import '../../../../Widgets/SubscriptionTab.dart';
import '../../../Controllers/MemberEditController.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';
import '../Widgets/MembersCard.dart';

class NewMemberEditPageSA extends StatefulWidget {
  const NewMemberEditPageSA({
    super.key,
    required this.titles,
    // required this.pendingMembers,
    // required this.rejectedMembers,
  });
  final String titles;
  // final List<GetAllMembers> pendingMembers;
  // final List<GetAllMembers> rejectedMembers;

  @override
  State<NewMemberEditPageSA> createState() => _NewMemberEditPageSAState();
}

class _NewMemberEditPageSAState extends State<NewMemberEditPageSA>
    with TickerProviderStateMixin {
  TabController? controller;
  EncryptData encryptData = new EncryptData();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MemberEditCon>().init();
    });
    controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Active'),
    Tab(text: 'InActive')
  ];

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarSubs(widget.titles, theme, context,
            controller: controller, myTabs: myTabs),
        body: (context.watch<MemberEditCon>().allMembers.isEmpty &&
                context.watch<MemberEditCon>().allInActiveMembers.isEmpty)
            ? Center(
                child:
                    // Platform.isAndroid?
                    CircularProgressIndicator(
                        // strokeWidth: 1,
                        ) //  )
                )
            : TabBarView(
                controller: controller,
                children: [
                  Container(
                    width: ScreenSpace.width(context),
                    height: ScreenSpace.bodyheight(context),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Column(
                      children: [
                        SearchWidgetMember(
                            theme: theme,
                            cont: context
                                .read<MemberEditCon>()
                                .textEditingController,
                            filter: context.read<MemberEditCon>().filterList),
                        SizedBox(
                          height: ScreenSpace.bodyheight(context) * 0.01,
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: context
                                .read<MemberEditCon>()
                                .filterallMembers
                                .length,
                            itemBuilder: (BuildContext context, int index) {
                              final contact = context
                                  .read<MemberEditCon>()
                                  .filterallMembers[index];
                              return MemberCardPage(
                                contact,
                                isActive: 1,
                                callback: () {
                                  context.read<MemberEditCon>().mapData(context
                                      .read<MemberEditCon>()
                                      .filterallMembers[index]);
                                },
                                indx: index,
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: ScreenSpace.width(context),
                    height: ScreenSpace.bodyheight(context),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Column(
                      children: [
                        SearchWidgetMember(
                            theme: theme,
                            cont: context
                                .read<MemberEditCon>()
                                .textEditingController,
                            filter: context.read<MemberEditCon>().filterList),
                        SizedBox(
                          height: ScreenSpace.bodyheight(context) * 0.01,
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: context
                                .read<MemberEditCon>()
                                .filterallInActiveMembers
                                .length,
                            itemBuilder: (BuildContext context, int index) {
                              final contact = context
                                  .read<MemberEditCon>()
                                  .filterallInActiveMembers[index];
                              return MemberCardPage(
                                contact,
                                callback: () {
                                  context.read<MemberEditCon>().mapData(context
                                      .read<MemberEditCon>()
                                      .filterallInActiveMembers[index]);
                                },
                                indx: index,
                                isActive: 0,
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ));
  }
}
