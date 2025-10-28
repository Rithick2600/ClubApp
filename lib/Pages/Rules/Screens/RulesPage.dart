// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, prefer_interpolation_to_compose_strings

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/RulesController.dart';
import 'package:clubapp/Pages/Rules/Widgets/NewRulesCard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';

class RulesPage extends StatefulWidget {
  const RulesPage({super.key, required this.titles});
  final String titles;
  @override
  State<RulesPage> createState() => _RulesPageState();
}

class _RulesPageState extends State<RulesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<RulesContoller>().restetAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ),
        body: Container(
          width: ScreenSpace.width(context),
          padding: const EdgeInsets.all(8.0),
          child: (context.watch<RulesContoller>().book.isEmpty)
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : Column(
                  children: [
                    SearchWidgetMember(
                      theme: theme,
                      cont: context.read<RulesContoller>().searchTxtCont,
                      filter: context.read<RulesContoller>().filterListNEw,
                    ),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () {
                          return context
                              .read<RulesContoller>()
                              .swipeRefreshIndiactor();
                        },
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: context
                              .watch<RulesContoller>()
                              .filterbookmerge
                              .length,
                          itemBuilder: (BuildContext context, int index) {
                            return NewRulesCard(
                              callback: () async {
                                context.read<RulesContoller>().viewDtailsPage(
                                    context
                                        .read<RulesContoller>()
                                        .filterbook[index]);
                              },
                              post: context
                                  .read<RulesContoller>()
                                  .filterbookmerge[index],
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
        ));
  }
}
