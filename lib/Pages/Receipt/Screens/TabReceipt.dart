import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:clubapp/Pages/Receipt/Screens/NewMemberReceipt/NewMemberReceipt.dart';
import 'package:clubapp/Pages/Receipt/Screens/NewReceipt.dart';
import 'package:clubapp/Pages/Receipt/Screens/RecieptScreen.dart';
import 'package:clubapp/Pages/Receipt/Screens/NewMemberReceipt/ViewNewMemRecp.dart';
import 'package:clubapp/Widgets/SubscriptionTab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class TabReceiptScreen extends StatefulWidget {
  TabReceiptScreen({super.key, required this.titles});
  final String titles;

  @override
  State<TabReceiptScreen> createState() => _TabReceiptScreenState();
}

class _TabReceiptScreenState extends State<TabReceiptScreen>
    with TickerProviderStateMixin {
  TabController? controller;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ReceiptCon>().resetAll();
      context.read<ReceiptCon>().newMemReswt();
    });
    controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Receipt'),
    Tab(text: 'New Member Receipt')
  ];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
        appBar: appbarSubs(widget.titles, theme, context,
            controller: controller, myTabs: myTabs),
        body: TabBarView(controller: controller, children: [
          ReceiptPage(titles: ''),
          NewMemRecieptview(
            titles: '',
          )
        ]),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("con indx: " + controller!.index.toString());
            if (controller!.index == 0) {
              context.read<ReceiptCon>().callMembersApi();
              context.read<ReceiptCon>().callProjectListApi();
              context.read<ReceiptCon>().resetAll();
              Get.to(() => RecieptNewPage(
                    titles: 'Receipt',
                  ));
            } else {
              Get.to(() => NewMemberReceipt(
                    titles: '',
                    isMap: true,
                  ));
            }
          },
          child: Icon(Icons.add),
        ));
  }
}
