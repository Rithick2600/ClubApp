// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Controllers/MeetingCont.dart';


class NewMeetingCard extends StatelessWidget {
  const NewMeetingCard({super.key, required this.post, required this.callback});
  //final BookByPidm post;
 final MeetingMerge post;
  final void Function() callback;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.titleSmall;
    
    return GestureDetector(
     // onTap: callback,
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
                  child: 
                  Container(
                    width: 120,
                      height: 120,
                      padding: EdgeInsets.all(25),
                      color: Colors.grey[200],
                    child: Image.asset(
                      "assets/stackbooks.png",
                      fit: BoxFit.cover,
                      
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: ExpansionTile(
                 iconColor: post.isUnseen == true?
                 theme.primaryColor :
                  Colors.black,
                  trailing: 
                  post.mergedData.length == 1?
                  const SizedBox():Icon(Icons.keyboard_arrow_down_sharp,
                  color:  post.isUnseen == true?
                 theme.primaryColor :
                  Colors.black,
                  ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      post.title.toString(),
                      style: titleSmallTextStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8.0),
                  ],
                ),
                 children: generate(context)
  //                [
  //   Text("Name : User "),
  //   Text("Phone No: "),
  //   const Text("isAdmin: No")
  // ],
              ),
            ),
          ],
        ),
      ),);
  }

  List<Widget> generate(BuildContext context){
      final theme = Theme.of(context);
    final bodyMediumTextStyle = theme.textTheme.bodyMedium;
    

    return  List.generate(post.mergedData .length,(index){
            return InkWell(
              onTap: (){
                 context.read<MeetingCon>().gotoDetailsPage(post.mergedData[index]);
                  //  context.read<MeetingCon>().gotoviewMediaPage(
                  //   post.mergedData[index].meetingMediaMaps
                  //  );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //   Text(
                  //  context.read<MeetingCon>().getrichTextData(post.mergedData[index].description.toString()),
                  //     style: theme.textTheme.titleMedium,
                  //     maxLines: 2,
                  //     overflow: TextOverflow.ellipsis,
                  //   ),
                   const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Icon(
                          Icons.today,
                          size: 20.0,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                        context.read<MeetingCon>().config.
                        alignDateT(post.mergedData[index].createdOn.toString()),// "12-06-2023",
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
                          post.mergedData[index].meetingLikescount .toString(),
                          style: bodyMediumTextStyle,
                        ),
                      ],
                    ),
                    Divider(
                      color: Colors.black,
                      // thickness: 0.5,
                    ),
                    // const SizedBox(height: 16.0),
                ],
              ),
            );
          });
  
  }
}