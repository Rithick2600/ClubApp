import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/MeetingCont.dart';
import '../../../Models/ServiceModels/GetMeettings/GetMeetings.dart';

class PostTileMeeting extends StatelessWidget {
  final MeetingByPidm post;
  final void Function() callback;

  const PostTileMeeting(this.post, {required this.callback, Key? key, }) : super(key: key);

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
                      "assets/communication.png",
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
                        color: post.memetingviewed == false?
                 theme.primaryColor :
                  Colors.black,
                    overflow: TextOverflow.ellipsis,
                  )),
                  // const SizedBox(height: 8.0),
                  // Text(
                  //   post.content,
                  //   style: bodyMediumTextStyle,
                  //   maxLines: 2,
                  //   overflow: TextOverflow.ellipsis,
                  // ),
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
                     context.read<MeetingCon>().config.alignDateT(
                      post.meetingTs.toString()),
                        style: bodyMediumTextStyle,
                      ),
                      // const SizedBox(width: 8.0),
                      // Icon(
                      //   Icons.comment,
                      //   size: 20.0,
                      //   color: theme.colorScheme.primary,
                      // ),
                      const SizedBox(width: 8.0),
                      Text(
                        post.meetingCmdCount.toString(),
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
                        post.meetingLikescount.toString(),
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
