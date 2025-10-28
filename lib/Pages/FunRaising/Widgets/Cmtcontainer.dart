// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Models/ServiceModels/FundModel/GetAllCmntFP.dart';


class CommentTileFP extends StatelessWidget {
   CommentTileFP({this.margin = 0.0, Key? key, required this.cmt})
      : super(key: key);
  FundPAllCmt? cmt;
  final double margin;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final bodyMedium = themeData.textTheme.bodyMedium;
    final italicBodyMedium = bodyMedium?.copyWith(fontStyle: FontStyle.italic);

    return 
    context.read<FunRsPCont>().allcmtList.isEmpty?
    Container()
    :
    Container(
      margin: EdgeInsets.all(margin),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(20.0)),
        color: themeData.cardColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "\"${cmt!.fprojectCommentsMap.comments}\"",
            style: italicBodyMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            "- ${cmt!.commandedbyName} | ${context.read<FunRsPCont>().config.alignDateT(cmt !.fprojectCommentsMap.sentTs)}",
            style: bodyMedium,
          ),
        ],
      ),
    );
  }
}
