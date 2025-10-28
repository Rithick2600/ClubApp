// ignore_for_file: prefer_const_constructors, must_be_immutable


import 'package:clubapp/Controllers/EventsController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Projects/Widgets/post_summary.dart';


class CommentsPageEvents extends StatelessWidget {
 // final String postId; this.postId,
   CommentsPageEvents( {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final cubit = context.read<CommentsCubit>();
    // final locals = Locals.of(context);

   // cubit.load(postId);
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appbarNew("Comments", theme, 
      context, ),//() { }
      body: 
           Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        PostSummary(context, "assets/books.webp", "Title",
                            "postAuthorName",''),
                        TextField(
                          keyboardType: TextInputType.multiline,
                          maxLines: 5,
                          controller:context.read<EventControler>().editYourComment,
                          decoration: InputDecoration(
                    focusedBorder: UnderlineInputBorder(),
                    enabledBorder: UnderlineInputBorder(),
                    border: UnderlineInputBorder(),
                    labelText:'Your Comment',
                    labelStyle:theme.textTheme.bodyMedium
                  ),
                        ),
                        const SizedBox(height: 8.0),
                        ElevatedButton(
                          onPressed: () {
                            //context.read<EventControler>().addcmt();
                          },
                          style: theme.elevatedButtonTheme.style,
                          child: Text("submitMyComment"),
                        ),
                      ],
                    ),
                  ),
                  // Expanded(
                  //   child: ListView.builder(
                  //     itemCount: context.watch<EventControler>().getallcmts.length,
                  //     itemBuilder: (context, index) {
                  //       final comment = context.read<EventControler>().getallcmts[index];
                  //      // return CommentTile(margin: 8.0);
                  //     },
                  //   ),
                  // ),
                ],
              ),
            )
    );
  }


}
