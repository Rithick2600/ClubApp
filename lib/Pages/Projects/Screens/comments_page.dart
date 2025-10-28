// ignore_for_file: prefer_const_constructors, must_be_immutable

import 'package:clubapp/Controllers/ProjectsController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/NewAppBar.dart';
import '../Widgets/comment_tile.dart';
import '../Widgets/post_summary.dart';

class CommentsPage extends StatelessWidget {
 // final String postId; this.postId,
   CommentsPage( {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final cubit = context.read<CommentsCubit>();
    // final locals = Locals.of(context);

   // cubit.load(postId);
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appbarNew("Comments",theme, 
      context, ),//() { }
      body: 
           Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    child: Form(
                      key: 
                      context.read<ProjectsCon>().formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          PostSummary(context, "assets/books.webp", 
                          context.read<ProjectsCon>().selectedProject!.title,
                          context.read<ProjectsCon>().selectedProject!.createdByName,
                          context.read<ProjectsCon>().config.alignDateT(
                          context.read<ProjectsCon>().selectedProject!.createdOn )
                          ),
                          TextFormField(
                            keyboardType: TextInputType.multiline,
                            maxLines: 5,
                            validator: (value){
                              if(value!.isEmpty){
                                return '*Required';
                              }
                              return null;
                            },
                            controller:context.read<ProjectsCon>().editYourComment,
                            decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(),
                      border: UnderlineInputBorder(),
                      labelText:'Your Comment',
                      labelStyle:theme.textTheme.bodyMedium
                                      ),
                          ),
                          const SizedBox(height: 8.0),
                          CustomBtn(label: 
                               
                                'submitMyComment', onTap: 
                                 context.watch<ProjectsCon>().comtLoad == true?null:
                                () {
                               context.read<ProjectsCon>().postCmtApi();
                                  },isclicked:  context.watch<ProjectsCon>().comtLoad,)
                          // ElevatedButton(
                          //   onPressed: () {
                          //     context.read<ProjectsCon>().postCmtApi();
                          //   },
                          //   style: theme.elevatedButtonTheme.style,
                          //   child: Text("submitMyComment"),
                          // ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: context.watch<ProjectsCon>().projectcmtlist.length,
                      itemBuilder: (context, index) {
                        final comment = context.read<ProjectsCon>().projectcmtlist[index];
                        return CommentTile( margin: 8.0, cmt: comment,);
                      },
                    ),
                  ),
                ],
              ),
            )
    );
  }


}
