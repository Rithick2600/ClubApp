// ignore_for_file: prefer_const_constructors, must_be_immutable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Projects/Widgets/post_summary.dart';
import '../Widgets/Cmtcontainer.dart';


class CommentsPageFDRaising extends StatelessWidget {
 // final String postId; this.postId,
   CommentsPageFDRaising ( {Key? key}) : super(key: key);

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
                    child: Form(
                      key:  context.read<FunRsPCont>().formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          PostSummary(context, "",
                          context.read<FunRsPCont>().selectedFunP!.title,
                            context.read<FunRsPCont>().selectedFunP!.createdByName,
                          context.read<FunRsPCont>().config.alignDateT(context.read<FunRsPCont>().selectedFunP!.createdOn)),
                          TextFormField(
                            keyboardType: TextInputType.multiline,
                            maxLines: 5,
                            controller:context.read<FunRsPCont>().editYourComment,
                            validator: (v){
                              if(v!.isEmpty){
                                return '*Required';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(),
                      border: UnderlineInputBorder(),
                      labelText:'Your Comment',
                      labelStyle:theme.textTheme.bodyMedium
                                      ),
                          ),
                          const SizedBox(height: 20.0),
                         CustomBtn(label: 
                                'submitMyComment', onTap: 
                                 context.watch<FunRsPCont>().cmtapicalled == true?null:
                                () {
                               context.read<FunRsPCont>().callPostCmt();
                                  },isclicked:  context.watch<FunRsPCont>().cmtapicalled,)
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: context.watch<FunRsPCont>().allcmtList.length,
                      itemBuilder: (context, index) {
                        final comment = context.read<FunRsPCont>().allcmtList[index];
                       return CommentTileFP(cmt: comment,);
                      },
                    ),
                  ),
                ],
              ),
            )
    );
  }
}
