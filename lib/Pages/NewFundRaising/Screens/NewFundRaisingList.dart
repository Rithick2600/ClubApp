// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unused_local_variable, avoid_unnecessary_containers, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';
import '../Widgets/NewFundTile.dart';

class NewFundRList extends StatefulWidget {
   NewFundRList({super.key, required this.titles});
  final String titles;

  @override
  State<NewFundRList> createState() => _NewFundRListState();
}

class _NewFundRListState extends State<NewFundRList> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<FunRsPCont>().restetAll();
    });
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(widget.titles,theme, context,),// () { }

      body: Container(
         padding: const EdgeInsets.all(8.0),
child: Column(
  children: [
     SearchWidgetMember(theme: theme, cont:  context.read<FunRsPCont>().searchTxtCont, 
            filter: context.read<FunRsPCont>().filterList),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),

     RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<FunRsPCont>()
                          .swipeRefreshIndiactor();
                    },
        child: Expanded(
                child: RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<FunRsPCont>()
                          .swipeRefreshIndiactor();
                    },
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount:  context.watch<FunRsPCont>().filterProjectlist.length,
                    itemBuilder: (BuildContext context, int index) {
                      final post = context.read<FunRsPCont>().filterProjectlist[index];
                      return NewFundTile(theme: theme, post: post,isActive: 1,);
                    },
                  ),
                ),
              ),
      ),
  ],
),
      ));
  }
}

