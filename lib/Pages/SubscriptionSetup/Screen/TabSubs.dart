import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/SubscriptionCon.dart';
import 'package:clubapp/Pages/SubscriptionSetup/Screen/SubscriptionSetup.dart';
import 'package:clubapp/Pages/SubscriptionSetup/widgets/LoginSubsWidgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/SubscriptionTab.dart';

class TabSubsScreen extends StatefulWidget {
  const TabSubsScreen({super.key, required this.titles});
  final String titles;

  @override
  State<TabSubsScreen> createState() => _TabSubsScreenState();
}

class _TabSubsScreenState extends State<TabSubsScreen>  with TickerProviderStateMixin{
  TabController? controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<SubscriptionCon>().initLoginsubs();
      context.read<SubscriptionCon>().resetSetup(this);
    });
    controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }
  
   static const List<Tab> myTabs = <Tab>[
    Tab( text: 'Subscription Setup'),
    Tab(text: 'New Member Subscription')
  ];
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
       SubscriptionSetup(titles: 'Subscription'),
       LoginSubscription()
      ]));
  }
}





