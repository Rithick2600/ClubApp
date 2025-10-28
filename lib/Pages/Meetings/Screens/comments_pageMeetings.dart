// ignore_for_file: prefer_const_constructors, must_be_immutable


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/MeetingCont.dart';
import '../../../Widgets/CustomBtn.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Projects/Widgets/post_summary.dart';
import '../Widgets/MeetingCmt.dart';


class CommentsPageMeetings extends StatelessWidget {
 // final String postId; this.postId,
   CommentsPageMeetings( {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appbarNew("Comments", theme, 
      context,),// () { }
      body: 
           Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    child: Form(
                      key: context.read<MeetingCon>().formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          PostSummary(context, "", 
                          context.read<MeetingCon>().selectedMeeting!.title,
                          context.read<MeetingCon>().selectedMeeting!.createdByName,
                            context.read<MeetingCon>().config.alignDateT(context.read<MeetingCon>().selectedMeeting!.createdOn)),
                          TextFormField(
                            keyboardType: TextInputType.multiline,
                            maxLines: 5,
                            controller:context.read<MeetingCon>().editYourComment,
                            validator: (v){
                                if(v!.isEmpty){
                                  return "*Required";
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
                          const SizedBox(height: 8.0),
                           CustomBtn(label: 
                               
                                'submitMyComment', onTap: 
                                 context.watch<MeetingCon>().cmtapicalled == true?null:
                                () {
                               context.read<MeetingCon>().callPostCmt();
                                  },isclicked:  context.watch<MeetingCon>().cmtapicalled,)
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: context.watch<MeetingCon>().allCmts.length,
                      itemBuilder: (context, index) {
                        final comment = context.read<MeetingCon>().allCmts[index];
                        return CommentTileMeeting( cmt: comment,);
                      },
                    ),
                  ),
                ],
              ),
            )
    );
  }


}
