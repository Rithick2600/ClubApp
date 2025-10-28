// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new


import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/MeetingCont.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import '../Widgets/post_tileBooks.dart';
import '../../../Widgets/NewAppBar.dart';
import '../Widgets/MeetingPostile.dart';

class MeetingsPage extends StatefulWidget {
   const MeetingsPage({super.key, required this.titles});
  final String titles;
  @override
  State<MeetingsPage> createState() => _MeetingsPageState();
}

class _MeetingsPageState extends State<MeetingsPage> {
@override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MeetingCon>().restAll();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(widget.titles, theme, context,),// () { }
      body: 
     context.watch<MeetingCon>().meetinglist.isEmpty?
     Center(child: CircularProgressIndicator())
     : Container(
        width: ScreenSpace.width(context),
              padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SearchWidgetMember(theme: theme, cont:  context.read<MeetingCon>().searchTxtCont, 
            filter: context.read<MeetingCon>().filterList),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
            Expanded(
              child: RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<MeetingCon>()
                          .swipeRefreshIndiactor();
                    },
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount:  // context.watch<MeetingCon>().filtermeetingMergedata.length,
                  context.watch<MeetingCon>().filtermeetinglist.length,
                  itemBuilder: (BuildContext context, int index) {
                    final post = 
                    //context.watch<MeetingCon>().filtermeetingMergedata[index] ;
                    context.read<MeetingCon>().filtermeetinglist[index];
                    return 
                    PostTileMeeting(
                                  post,
                                  callback: () {
                                      context.read<MeetingCon>().gotoDetailsPage(post);
                                  } 
                                );
              
                    // NewMeetingCard(post: post, 
                    // callback: (){});
                  },
                ),
              ),
            ),
          ],
        ),
      ));
  }
}

