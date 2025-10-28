import 'package:clubapp/Controllers/EventsController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Models/ServiceModels/EventModel/GetEventModel.dart';

class PostEventTile extends StatelessWidget {
  final EventPostView post;
  final void Function() callback;

  const PostEventTile(this.post, {required this.callback, Key? key, }) : super(key: key);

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
                      "assets/planner.png",
                      fit: BoxFit.cover,
                     
                    ),
                  ),
                ),
                // Visibility(
                //   visible: post.isBookmarked,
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
                    style: titleSmallTextStyle?.copyWith(
                        color: post.eventviewd == false?
                 theme.primaryColor :
                  Colors.black
                      ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    context.read<EventControler>().getrichTextData(post.description.toString()),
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
                       context.read<EventControler>().config.
                       alignDateT(post.eventTs),
                        style: bodyMediumTextStyle,
                      ),
                      // const SizedBox(width: 8.0),
                      // Icon(
                      //   Icons.comment,
                      //   size: 20.0,
                      //   color: theme.colorScheme.primary,
                      // ),
                      // const SizedBox(width: 8.0),
                      // Text(
                      //   post.commentsCount.toString(),
                      //   style: bodyMediumTextStyle,
                      // ),
                      const SizedBox(width: 8.0),
                      Icon(
                        Icons.remove_red_eye,
                        size: 20.0,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        post.eventLikecount.toString(),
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
