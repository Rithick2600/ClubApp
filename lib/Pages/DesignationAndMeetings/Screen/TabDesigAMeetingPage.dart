// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, unnecessary_string_interpolations
import 'package:clubapp/Constant/Encription.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Widgets/SubscriptionTab.dart';
import '../../../Constant/RoutesNames.dart';
import '../../../Controllers/DesignationController.dart';
import '../widgets/DesignationIDsPage.dart';
import '../widgets/MeetingIDsPage.dart';

class TabDesignMeetingPage extends StatefulWidget {
  const TabDesignMeetingPage({
    super.key,
    required this.titles,
  });
  final String titles;

  @override
  State<TabDesignMeetingPage> createState() => _TabDesignMeetingPageState();
}

class _TabDesignMeetingPageState extends State<TabDesignMeetingPage>
    with TickerProviderStateMixin {
  TabController? controller;
  EncryptData encryptData = new EncryptData();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DesignationController>().init();
    });
    controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Designation'),
    Tab(text: 'Meeting')
  ];

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarSubs(widget.titles, theme, context,
          controller: controller, myTabs: myTabs),
      body: 
     
           TabBarView(
              controller: controller,
              children: [

                DesignationIDPage(theme: theme),

                MeetingsIdsPage(theme: theme)
              ],
            ),
      floatingActionButton:
     
       FloatingActionButton(
        onPressed: () {
           controller!.index == 0?
          Get.toNamed(RoutesName.addDesignation)!.then((value) {
            context.read<DesignationController>().init();
          }):

            Get.toNamed(RoutesName.addMeetings)!.then((value) {
            context.read<DesignationController>().init();
          });
        },
        child: Icon(Icons.add),
      )
      ,
    );
  }
}



