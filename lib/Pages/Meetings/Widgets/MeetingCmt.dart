import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Controllers/MeetingCont.dart';
import '../../../Models/ServiceModels/GetMeettings/GetAllCmtMeeting.dart';


class CommentTileMeeting extends StatelessWidget {
   CommentTileMeeting({this.margin = 0.0, Key? key, required this.cmt})
      : super(key: key);
  GetMeetingAllCmt? cmt;
  final double margin;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final bodyMedium = themeData.textTheme.bodyMedium;
    final italicBodyMedium = bodyMedium?.copyWith(fontStyle: FontStyle.italic);

    return 
    context.read<MeetingCon>().allCmts.isEmpty?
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
            "\"${cmt!.comments}\"",
            style: italicBodyMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            "- ${cmt!.commandedByName} | ${context.read<MeetingCon>().config.alignDateT(cmt!.sentTs)}",
            style: bodyMedium,
          ),
        ],
      ),
    );
  }
}
