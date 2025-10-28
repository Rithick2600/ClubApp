import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/ScreenSpace.dart';
import '../../../../Controllers/FundPCont.dart';
import '../../../Members/widgets/SearchwidgetsMem.dart';
import '../../Widgets/NewFundTile.dart';

class InActivewidgets extends StatelessWidget {
  const InActivewidgets({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SearchWidgetMember(
              theme: theme,
              cont: context.read<FunRsPCont>().searchTxtCont,
              filter: context.read<FunRsPCont>().filterList),
          SizedBox(
            height: ScreenSpace.bodyheight(context) * 0.01,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () {
                return context.read<FunRsPCont>().swipeRefreshIndiactor();
              },
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: context
                    .watch<FunRsPCont>()
                    .filterProjectlistInactive
                    .length,
                itemBuilder: (BuildContext context, int index) {
                  final post = context
                      .read<FunRsPCont>()
                      .filterProjectlistInactive[index];
                  return NewFundTile(
                    theme: theme,
                    post: post,
                    isActive: 0,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
