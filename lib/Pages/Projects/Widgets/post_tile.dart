
import 'package:clubapp/Controllers/ProjectsController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Models/ServiceModels/ProjectModel/GetProjectModel.dart';

class PostTile extends StatelessWidget {
  final ProjectByPidm post;
  final void Function() callback;

  const PostTile(this.post, {required this.callback, Key? key, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.titleSmall;
    final bodyMediumTextStyle = theme.textTheme.bodyMedium;
    
    return GestureDetector(
      onTap: callback,
      child: Container(
        margin: const EdgeInsets.all(5.0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20.0)),
          color: theme.cardColor,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    bottomLeft: Radius.circular(20.0),
                  ),
                  child: Container(
                     width: 120,
                      height: 120,
                      color: Colors.grey[200],
                      padding: EdgeInsets.all(25),
                    child: Image.asset(
                      "assets/inventory.png",
                      fit: BoxFit.cover,
                     
                    ),
                  ),
                ),
                // Visibility(
                //   visible:true,
                //   child: Positioned(
                //     left: 8.0,
                //     top: 8.0,
                //     child: Icon(
                //       Icons.bookmark,
                //       color: theme.colorScheme.primary,
                //     ),
                //   ),
                // ),
              ],
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    post.title,
                    style: titleSmallTextStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                     context.read<ProjectsCon>().getrichTextData(post.description.toString()),
                   // post.description,
                    style: bodyMediumTextStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      Icon(
                        Icons.today,
                        size: 20.0,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                     context.read<ProjectsCon>().config.alignDateT(
                       post.createdOn.toString()),
                        style: bodyMediumTextStyle,
                      ),
                      const SizedBox(width: 8.0),
                      Icon(
                        Icons.comment,
                        size: 20.0,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        post.commentsCnt .toString(),
                        style: bodyMediumTextStyle,
                      ),
                      const SizedBox(width: 8.0),
                      Icon(
                        Icons.remove_red_eye,
                        size: 20.0,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        post.viewCnt .toString(),
                        style: bodyMediumTextStyle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
