// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors


import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/MeetingCont.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';

class MeetingMembersDetails extends StatefulWidget {
  const MeetingMembersDetails({super.key, required this.title});
  final String title;
  @override
  State<MeetingMembersDetails> createState() => _MeetingMembersDetailsState();
}

class _MeetingMembersDetailsState extends State<MeetingMembersDetails> {
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
        appBar: appbarNew(
         widget.title,
          theme,
          context,
        ),
        body: Container(
          padding: const EdgeInsets.all(8.0),
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          child: Column(
            children: [
              SearchWidgetMember(
                  theme: theme,
                  cont: textEditingController,
                  filter: context.read<MeetingCon>().filterListMembers),
              SizedBox(
                height: ScreenSpace.bodyheight(context) * 0.01,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: context.watch<MeetingCon>().filtermemberlist.length,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      // margin: const EdgeInsets.only(bottom:10.0),
                      padding: EdgeInsets.symmetric(
                          vertical: ScreenSpace.bodyheight(context) * 0.01,
                          horizontal: ScreenSpace.width(context) * 0.01),
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Column(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                          alignment: Alignment.center,
                                          width: ScreenSpace.bodyheight(context) *
                                              0.06,
                                          height: ScreenSpace.bodyheight(context) *
                                              0.06,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.grey[200]),
                                          padding: EdgeInsets.all(10),
                                          child: Center(
                                            child: Icon(
                                              Icons.account_circle_sharp,
                                              color: theme.primaryColor,
                                              size:
                                                  ScreenSpace.bodyheight(context) *
                                                      0.04,
                                            ),
                                          )),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(width: ScreenSpace.width(context) * 0.02),
                              Container(
                                width: ScreenSpace.width(context)*0.575,
                                child: Text(
                                  context.watch<MeetingCon>().filtermemberlist[index].meetingmemberlist,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                           Container(
                            alignment: Alignment.centerRight,
                             width: ScreenSpace.width(context)*0.21,
                             child: Text(
                               context.watch<MeetingCon>().filtermemberlist[index].prefreance,
                               style: theme.textTheme.bodyMedium?.copyWith(
                                   color: Colors.grey,)
                             ),
                           ),
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ));
  }
}
