import 'package:clubapp/Models/ServiceModels/ProjectModel/GetCommentsProject.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Controllers/ProjectsController.dart';

class CommentTile extends StatelessWidget {
   CommentTile({this.margin = 0.0, Key? key, required this.cmt})
      : super(key: key);
  ProjectGetCmt? cmt;
  final double margin;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final bodyMedium = themeData.textTheme.bodyMedium;
    final italicBodyMedium = bodyMedium?.copyWith(fontStyle: FontStyle.italic);

    return 
    context.read<ProjectsCon>().projectcmtlist.isEmpty?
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
            "\"${cmt!.projectCommentsMap!.comments}\"",
            style: italicBodyMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            "- ${cmt!.commandBy} | ${context.read<ProjectsCon>().config.alignDateT(cmt!.projectCommentsMap!.sentTs)}",
            style: bodyMedium,
          ),
        ],
      ),
    );
  }
}
