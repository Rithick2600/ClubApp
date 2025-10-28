// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/MemberEditController.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';

class MemberCardPage extends StatelessWidget {
  final GetAllMembers contact;
  final int indx;
  final int isActive;
  final void Function() callback;

  const MemberCardPage(this.contact,
      {required this.callback, Key? key, required this.indx, required this.isActive})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.headlineSmall;
    final bodyMediumTextStyle = theme.textTheme.titleMedium;

    return GestureDetector(
      onTap: callback,
      child: Container(
        // margin: const EdgeInsets.only(bottom:10.0),
        padding: EdgeInsets.symmetric(
            vertical: ScreenSpace.bodyheight(context) * 0.01,
            horizontal: ScreenSpace.width(context) * 0.01),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          color: theme.cardColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        contact.profilePicUrl
                                .contains("http://192.168.0.162:1995")
                            ? Container(
                                alignment: Alignment.center,
                                width: ScreenSpace.bodyheight(context) * 0.065,
                                height: ScreenSpace.bodyheight(context) * 0.065,
                                child: CircleAvatar(
                                    backgroundImage:
                                        NetworkImage(contact.profilePicUrl)
                                    //AssetImage(contact.profilePicUrl),
                                    ),
                              )
                            : Container(
                                alignment: Alignment.center,
                                width: ScreenSpace.bodyheight(context) * 0.065,
                                height: ScreenSpace.bodyheight(context) * 0.065,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey[200]),
                                padding: EdgeInsets.all(8),
                                child: Center(
                                  child: Icon(
                                    Icons.account_box_rounded,
                                    color: theme.primaryColor,
                                    size:
                                        ScreenSpace.bodyheight(context) * 0.04,
                                  ),
                                )),
                      ],
                    ),
                  ],
                ),
                SizedBox(width: ScreenSpace.width(context) * 0.02),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      
                      width: ScreenSpace.width(context)*0.65,
                      child: Text(
                        contact.firstName+' '+contact.lastName,
                        style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),

                    // Text(
                    //   contact.profession.toString(),
                    //   style:  theme.textTheme.bodyMedium?.copyWith(
                    //     color: Colors.grey
                    //   ),
                    // ),

                    Container(
                     width: ScreenSpace.width(context)*0.65,
                      height: ScreenSpace.bodyheight(context) * 0.048,
                      // margin: EdgeInsets.all(10),
                      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: theme.primaryColor)),
                      child: DropdownButton(                 
                        underline: SizedBox(),
                        hint: Text(
                          "Designation: ",
                          style: theme.textTheme.bodySmall!
                              .copyWith(color: theme.primaryColor),
                        ),
                        value: contact.designation.isNotEmpty ? contact.designation : null,
                        //contact.designationName,
                        //context.read<MemberEditCon>().selectedDesign,
                        //context.read<MemberEditCon>().design(contact.designationId),
                        icon: Icon(
                          Icons.arrow_drop_down,
                          color: theme.primaryColor,
                        ),
                        iconSize: 30,
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: theme.primaryColor),
                        isExpanded: true,
                        onChanged:
                        contact.designationId == 6 ? null:
                         (val) {
                          print(contact.designationId);
                           if(isActive == 1){
                           context.read<MemberEditCon>().designationChoosed(val.toString(),indx);
                          }else{
                           context.read<MemberEditCon>().designationInActiveChoosed(val.toString(),indx);
                          }
                        },
                        items: context
                            .read<MemberEditCon>()
                            .designationid
                            .map((e) {
                          return DropdownMenuItem(
                              value: e.value,
                              child: Text(
                                e.value.toString(),
                                style: theme.textTheme.bodySmall!
                                    .copyWith(color: theme.primaryColor),
                              ));
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: ScreenSpace.bodyheight(context)*0.015,),
                    //  Container(
                    //   width: ScreenSpace.width(context)*0.65,
                    //   height: ScreenSpace.bodyheight(context) * 0.048,
                    //   // margin: EdgeInsets.all(10),
                    //   padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                    //   decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(8),
                    //       border: Border.all(color: theme.primaryColor)),
                    //   child: DropdownButton(
                    //     underline: SizedBox(),
                    //     hint: Text(
                    //       "Meeting: ",
                    //       style: theme.textTheme.bodySmall!
                    //           .copyWith(color: theme.primaryColor),
                    //     ),
                    //     value: null,//contact.meetingName,
                    //      icon: Icon(
                    //       Icons.arrow_drop_down,
                    //       color: theme.primaryColor,
                    //     ),
                    //     iconSize: 30,
                    //     style: theme.textTheme.bodySmall!
                    //         .copyWith(color: theme.primaryColor),
                    //     isExpanded: true,
                    //     onChanged: (val) {
                    //       if(isActive == 1){
                    //        context.read<MemberEditCon>().meetingtypeActiveChoosed(val.toString(),indx);
                    //       }else{
                    //        context.read<MemberEditCon>().meetingtypeInActiveChoosed(val.toString(),indx);
                    //       }
                    //     },
                    //     items: context
                    //         .read<MemberEditCon>()
                    //         .meetingTypes
                    //         .map((e) {
                    //       return DropdownMenuItem(
                    //           value: e.value.toString(),
                    //           child: Text(
                    //             e.value.toString(),
                    //             style: theme.textTheme.bodySmall!
                    //                 .copyWith(color: theme.primaryColor),
                    //           ));
                    //     }).toList(),
                    //   ),
                    // )
                  ],
                ),
              ],
            ),
            StatefulBuilder(builder: (context, st) {
              return Checkbox(
                checkColor: Colors.white,
                //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                value: contact.isactive,
                onChanged: (bool? value) {
                  st(() {
                    if(isActive == 1){
                    context.read<MemberEditCon>().changeActive(indx);

                    }else{
                     context.read<MemberEditCon>().changeInActive(indx);

                    }
                    // context.read<MeetingCreatCon>().attendancechoosed[0] = !context.read<MeetingCreatCon>().attendancechoosed[0];
                  });
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
