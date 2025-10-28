// ignore_for_file: prefer_const_constructors

import 'package:clubapp/Controllers/BookController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Models/ServiceModels/BookModel/BookService.dart';

class BookPostTile extends StatelessWidget {
  final BookByPidm post;
  final void Function() callback;

  const BookPostTile(this.post, {required this.callback, Key? key, }) : super(key: key);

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
                  child: 
                  // ALLTypePDF(document: post.booksMediaMaps[0].pdfDocument),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    post.title.toString(),
                    style: titleSmallTextStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                 context.read<Bookcontroller>().getrichTextData(post.description.toString()),
                    style: bodyMediumTextStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
    //Container(
    //   width: ScreenSpace.width(context),
    //   //height: ScreenSpace.bodyheight(context)*0.15,
    //   padding: EdgeInsets.symmetric(horizontal: 10),
    //   child: fq.QuillEditor.basic(
    //     controller: post.controller,
    //     readOnly: true, // true for view only mode
    //   ),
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
                      context.read<Bookcontroller>().config.
                      alignDateT(post.createdOn.toString()),// "12-06-2023",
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
                        post.bookLikecount.toString(),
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
