import 'package:clubapp/Models/ServiceModels/FundModel/FundModel.dart';
import 'package:clubapp/Pages/NewFundRaising/New%20Fund%20Screen/widgets/InactivePage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Widgets/SubscriptionTab.dart';
import 'widgets/ActivePage.dart';

class TabfundPage extends StatefulWidget {
  const TabfundPage({super.key, required this.titles});
  final String titles;

  @override
  State<TabfundPage> createState() => TabfundPageState();
}

class TabfundPageState extends State<TabfundPage>
    with TickerProviderStateMixin {
  TabController? controller;
  static String linkFundid = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
           await  context.read<FunRsPCont>().restetAll();
      if (linkFundid != '') {
       await Future.delayed(Duration(seconds: 2));
        FundByPidm? post =
            await context.read<FunRsPCont>().getListDetails(linkFundid);
        if (post != null) {
          context.read<FunRsPCont>().gotoFPDetailsPage(post, post.isActive).then((value) {
            setState(() {
            linkFundid='';              
            });
          });
        }
      } 
    });
    controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }

  static const List<Tab> myTabs = <Tab>[Tab(text: 'Live'), Tab(text: 'Closed')];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
        appBar: appbarSubs(widget.titles, theme, context,
            controller: controller, myTabs: myTabs),
        body: context.watch<FunRsPCont>().projectlist.isEmpty &&
                context.watch<FunRsPCont>().projectlistInactive.isEmpty
            ? Center(
                child: CircularProgressIndicator(),
              )
            : TabBarView(controller: controller, children: [
                Activewidgets(theme: theme),
                InActivewidgets(theme: theme)
              ]));
  }
}
