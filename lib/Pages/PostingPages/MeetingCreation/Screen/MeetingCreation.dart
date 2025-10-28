// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/GetMeetings.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
// import '../../../../Controllers/CreationController/EventCreatcont.dart';
import '../../../../Constant/UserDetails.dart';
import '../../../../Controllers/CreationController/MeetingCreateController.dart';
import '../../../../Widgets/NewAppBar.dart';

class Meetingcreations extends StatefulWidget {
  Meetingcreations({super.key, required this.titles, this.selectedMeeting});
  final String titles;
  MeetingByPidm? selectedMeeting;
  @override
  State<Meetingcreations> createState() => _MeetingcreationsState();
}

class _MeetingcreationsState extends State<Meetingcreations> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MeetingCreatCon>().resetAll();

      if (widget.selectedMeeting != null) {
        context.read<MeetingCreatCon>().mapValues(widget.selectedMeeting!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ), // () { }
        body: Container(
            width: ScreenSpace.width(context),
            //  height: ScreenSpace.bodyheight(context),
            padding: Paddings.padding3(context),
            child: SingleChildScrollView(
              child: Form(
                key: context.read<MeetingCreatCon>().formkey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[0],
                          textCapitalization: TextCapitalization.sentences,
                          decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              border: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              labelText: 'Title',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor)),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "*Required";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //    Container(
                      //   padding: EdgeInsets.all(10),
                      //   child: TextFormField(
                      //  controller: context.read<MeetingCreatCon>().mycontroller[1],
                      //    maxLines: 12,
                      //    decoration: InputDecoration(
                      //      focusedBorder: UnderlineInputBorder(
                      //        borderSide: BorderSide(color: theme.primaryColor)
                      //      ),
                      //      enabledBorder: UnderlineInputBorder(
                      //        borderSide: BorderSide(color: theme.primaryColor)
                      //      ),
                      //      border: UnderlineInputBorder(
                      //        borderSide: BorderSide(color: theme.primaryColor)
                      //      ),
                      //      labelText:'Content',
                      //        alignLabelWithHint: true,
                      //      labelStyle:theme.textTheme.bodyMedium?.
                      //      copyWith(
                      //       color: theme.primaryColor
                      //      )
                      //    ),
                      //     validator: (value) {
                      //       if(value!.isEmpty){
                      //   return "*Required";
                      //       }
                      //       return null;
                      //     },
                      //   ),
                      // ),

                      //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context
                                .read<MeetingCreatCon>()
                                .showDate(context, 2);
                          },
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[2],
                          readOnly: true,
                          decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              border: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              labelText: 'Meeting date',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.calendar_month_outlined,
                                color: theme.primaryColor,
                              )),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "*Required";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context
                                .read<MeetingCreatCon>()
                                .showTime(context, 3);
                          },
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[3],
                          readOnly: true,
                          decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              border: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              labelText: 'From Time',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.access_time,
                                color: theme.primaryColor,
                              )),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "*Required";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<MeetingCreatCon>().showTime(context, 7,
                                context.read<MeetingCreatCon>().totime);
                          },
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[7],
                          readOnly: true,
                          decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              enabledBorder: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              border: UnderlineInputBorder(
                                  borderSide:
                                      BorderSide(color: theme.primaryColor)),
                              labelText: 'To Time (Optional)',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.access_time,
                                color: theme.primaryColor,
                              )),
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
 Container(
                        width: ScreenSpace.width(context),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  width: 1, color: theme.primaryColor)),
                          //borderRadius: BorderRadius.circular(8)
                        ),
                        child: DropdownButton(
                          underline: SizedBox(),
                          hint: Text(
                            "Meeting Type: ",
                            style: theme.textTheme.bodyMedium!
                                .copyWith(color: theme.primaryColor),
                          ),
                          value: context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop,
                          icon: Icon(
                            Icons.arrow_drop_down,
                            color: theme.primaryColor,
                          ),
                          iconSize: 30,
                          style: theme.textTheme.bodySmall!
                              .copyWith(color: theme.primaryColor),
                          isExpanded: true,
                          onChanged: (val) {
                            context
                                .read<MeetingCreatCon>()
                                .meetingChoosed(val.toString());
                          },
                          items: context
                              .read<MeetingCreatCon>()
                              .meetingList
                              .map((e) {
                            return DropdownMenuItem(
                                value: e.value,
                                child: Text(
                                  e.value.toString(),
                                  style: theme.textTheme.bodyMedium!
                                      .copyWith(color: theme.primaryColor),
                                ));
                          }).toList(),
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),

                      //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{
                      //    context.read<MeetingCreatCon>().showDate(context,4);
                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[4],
                      //   readOnly: true,
                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'Last Register date',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  ),
                      //  suffixIcon: Icon(Icons.calendar_month_outlined,
                      //  color: theme.primaryColor,
                      //  )
                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),

                      // SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                     (context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!='Regular Meeting'&&context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!=null)? Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {},
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[5],

                          decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            border: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            labelText: 'Link',
                            labelStyle: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.primaryColor),
                          ),
                          // validator: (value) {
                          //   if(value!.isEmpty){
                          //       return "*Required";
                          //   }
                          //   return null;
                          // },
                        ),
                      ):Container(),
                      // SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                     (context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!='Online Meeting'&&context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!=null)? Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {},
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[6],
                          maxLines: 4,
                          decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            border: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            labelText: 'Venue',
                            labelStyle: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.primaryColor),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "*Required";
                            }
                            return null;
                          },
                        ),
                      ):Container(),
                     
                      //           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[7],

                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'Address 2',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  ),

                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),
                      //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[8],
                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'City',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  ),

                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),
                      //                      SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //    //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[9],

                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'State',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  ),

                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),
                      //                      SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //    //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[10],

                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'Pincode',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  ),
                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),
                      //     SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      //               Container(
                      //           padding: EdgeInsets.all(10),
                      //           child: TextFormField(
                      //           onTap: ()async{
                      //                context.read<MeetingCreatCon>().getFiels();
                      //           },
                      //             controller: context.read<MeetingCreatCon>().mycontroller[11],
                      //             readOnly: true,
                      //             style: theme.textTheme.bodySmall?.copyWith(
                      //               color: Colors.white
                      //             ),
                      //              decoration: InputDecoration(
                      //            focusedBorder: UnderlineInputBorder(
                      //              borderSide: BorderSide(color: theme.primaryColor)
                      //            ),
                      //            enabledBorder: UnderlineInputBorder(
                      //              borderSide: BorderSide(color: theme.primaryColor)
                      //            ),
                      //            border: UnderlineInputBorder(
                      //              borderSide: BorderSide(color: theme.primaryColor)
                      //            ),
                      //            labelText:'Attachemnets',
                      //            labelStyle:theme.textTheme.bodyMedium?.
                      //            copyWith(
                      //             color: theme.primaryColor
                      //            ),
                      //            suffixIcon: Icon(Icons.photo_camera_back,
                      //            color: theme.primaryColor,
                      //            )
                      //              ),
                      //           validator: (value) {
                      //             if(value!.isEmpty){
                      //                 return "*Required";
                      //             }
                      //             return null;
                      //           },
                      //             ),
                      //               ),
                      //               SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
                      //            // :
                      //            context.read<MeetingCreatCon>(). files.isEmpty ? Container(

                      //             ):
                      //                SizedBox(
                      //                // color: Colors.red,
                      //         width: ScreenSpace.width(context),
                      //         height: ScreenSpace.bodyheight(context)*0.15,
                      //                 child: ListView.builder(
                      //                   shrinkWrap: true,
                      //                   scrollDirection: Axis.horizontal,
                      //                   itemCount: context.watch<MeetingCreatCon>(). files.length,
                      //                   itemBuilder: (BuildContext context, int index) {
                      //           var  fileimg = context.watch<MeetingCreatCon>(). files[index];

                      //             return
                      //             Container(
                      //               margin: EdgeInsets.symmetric(
                      //         horizontal: ScreenSpace.width(context)*0.02
                      //               ),
                      //             width: ScreenSpace.width(context)*0.3,
                      //            decoration: BoxDecoration(
                      //             border: Border.all(color: Colors.red),
                      //            color: Colors.white,

                      //            ),
                      //             child:
                      //            Stack(
                      //               children: [
                      //                 Image.file( fileimg,
                      //                 fit:BoxFit.cover,
                      //                 width: ScreenSpace.width(context)*0.3 ,
                      //                 height: ScreenSpace.bodyheight(context)*0.15,),

                      //               InkWell(
                      // onTap: (){
                      // Get.to(()=>PhotofilePage(fileimg,
                      // context.watch<MeetingCreatCon>(). files));
                      // },
                      //                child: Container(

                      //                ),
                      //              )
                      //               ],
                      //             ),
                      //           );
                      //                   },
                      //                 ),
                      //               ),
                      //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //  context.read<MeetingCreatCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{
                      //     showAttendance();
                      // },
                      //   controller: context.read<MeetingCreatCon>().mycontroller[7],
                      //   readOnly: true,
                      //    decoration: InputDecoration(
                      //  focusedBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  enabledBorder: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  border: UnderlineInputBorder(
                      //    borderSide: BorderSide(color: theme.primaryColor)
                      //  ),
                      //  labelText:'Select Attendance',
                      //  labelStyle:theme.textTheme.bodyMedium?.
                      //  copyWith(
                      //   color: theme.primaryColor
                      //  )
                      //    ),
                      // validator: (value) {
                      //   if(value!.isEmpty){
                      //       return "*Required";
                      //   }
                      //   return null;
                      // },
                      //   ),
                      //     ),
                      // SizedBox(height: 10,),
                    (context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!='Online Meeting'&&context
                              .read<MeetingCreatCon>()
                              .selectedMeetingDrop!=null)? Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            showFoodType();
                          },
                          controller:
                              context.read<MeetingCreatCon>().mycontroller[8],
                          readOnly: true,
                          decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            border: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            labelText: 'Select Food Type',
                            labelStyle: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.primaryColor),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "*Required";
                            }
                            return null;
                          },
                        ),
                      ):Container(),

                      widget.selectedMeeting == null
                          ? Column(
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                CustomBtn(
                                  label: 'Create New Meeting',
                                  onTap: context
                                              .watch<MeetingCreatCon>()
                                              .isclicked ==
                                          true
                                      ? null
                                      : () {
                                          context
                                              .read<MeetingCreatCon>()
                                              .validateLogin(
                                                  UserDetails.periodID);
                                        },
                                  isclicked: context
                                      .watch<MeetingCreatCon>()
                                      .isclicked,
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                CustomBtn(
                                  label: 'Update Meeting',
                                  onTap: context
                                              .watch<MeetingCreatCon>()
                                              .isclicked ==
                                          true
                                      ? null
                                      : () {
                                          context
                                              .read<MeetingCreatCon>()
                                              .validateUpdate(
                                                  UserDetails.periodID,
                                                  widget.selectedMeeting!);
                                        },
                                  isclicked: context
                                      .watch<MeetingCreatCon>()
                                      .isclicked,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                    label: 'Delete Meeting',
                                    onTap: () {
                                      showWarningDialog();
                                      // context.watch<MeetingCreatCon>().deleteMeetingApi(widget.selectedMeeting!.meetingMaster);
                                    },
                                    isclicked: context
                                        .watch<MeetingCreatCon>()
                                        .delebtn),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Send Notifications',
                                  onTap: () {
                                    context
                                        .read<MeetingCreatCon>()
                                        .SendNotifications(widget
                                            .selectedMeeting!.meetingMaster);
                                  },
                                  isclicked: context
                                      .watch<MeetingCreatCon>()
                                      .isclickednotify,
                                ),
                              ],
                            ),

                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
                    ]),
              ),
            )));
  }

  void showWarningDialog() async {
    Get.defaultDialog(
        // contentPadding:EdgeInsets.zero,
        title: 'Are you sure want to delete',
        content: Container(
          width: ScreenSpace.width(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text('No')),
              ),
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      context.read<MeetingCreatCon>().deleteMeetingApi(
                          widget.selectedMeeting!.meetingMaster);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
}

showAttendance() {
  Get.defaultDialog(
    title: 'Attendance',
    content: StatefulBuilder(builder: (context, st) {
      return Container(
        width: ScreenSpace.width(context),
        // height: ScreenSpace.bodyheight(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  checkColor: Colors.white,
                  //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                  value: context.read<MeetingCreatCon>().attendancechoosed[0],
                  onChanged: (bool? value) {
                    st(() {
                      context.read<MeetingCreatCon>().chooseAttendance(0);
                      // context.read<MeetingCreatCon>().attendancechoosed[0] = !context.read<MeetingCreatCon>().attendancechoosed[0];
                    });
                  },
                ),
                SizedBox(
                  width: 8,
                ),
                Container(
                  child: Text("ATTENDING"),
                )
              ],
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.02,
            ),
            Row(
              children: [
                Checkbox(
                  checkColor: Colors.white,
                  //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                  value: context.watch<MeetingCreatCon>().attendancechoosed[1],
                  onChanged: (bool? value) {
                    st(() {
                      context.read<MeetingCreatCon>().chooseAttendance(1);
                      //context.read<MeetingCreatCon>().attendancechoosed[1] = !context.read<MeetingCreatCon>().attendancechoosed[0];
                    });
                  },
                ),
                SizedBox(
                  width: 8,
                ),
                Container(
                  child: Text("NOT ATTENDING"),
                ),
              ],
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.02,
            ),
            ElevatedButton(
                onPressed: () {
                  context.read<MeetingCreatCon>().selectedattenDance();
                  Navigator.pop(context);
                },
                child: Text(
                  'OK',
                ))
          ],
        ),
      );
    }),
  );
}

showFoodType() {
  Get.defaultDialog(
    title: 'Food Type',
    content: StatefulBuilder(builder: (context, st) {
      return Container(
        width: ScreenSpace.width(context),
        // height: ScreenSpace.bodyheight(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  checkColor: Colors.white,
                  //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                  value: context.read<MeetingCreatCon>().foodchoosed[0],
                  onChanged: (bool? value) {
                    st(() {
                      context.read<MeetingCreatCon>().chooseFoodtype(0);
                      // context.read<MeetingCreatCon>().attendancechoosed[0] = !context.read<MeetingCreatCon>().attendancechoosed[0];
                    });
                  },
                ),
                SizedBox(
                  width: 8,
                ),
                Container(
                  child: Text("NON VEG"),
                )
              ],
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.02,
            ),
            Row(
              children: [
                Checkbox(
                  checkColor: Colors.white,
                  //fillColor: ,//MaterialStateProperty.resolveWith(getColor),
                  value: context.watch<MeetingCreatCon>().foodchoosed[1],
                  onChanged: (bool? value) {
                    st(() {
                      context.read<MeetingCreatCon>().chooseFoodtype(1);
                      //context.read<MeetingCreatCon>().attendancechoosed[1] = !context.read<MeetingCreatCon>().attendancechoosed[0];
                    });
                  },
                ),
                SizedBox(
                  width: 8,
                ),
                Container(
                  child: Text("VEG"),
                ),
              ],
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.02,
            ),
            ElevatedButton(
                onPressed: () {
                  context.read<MeetingCreatCon>().selectFood();
                  Navigator.pop(context);
                },
                child: Text(
                  'OK',
                ))
          ],
        ),
      );
    }),
  );
}
// ? pdf viewer
// pdffile == null
//                     ? Center(child: Container()):
//                   Container(
//                     width: ScreenSpace.width(context),
//                     height: ScreenSpace.bodyheight(context)*0.65,
//                    color: Colors.white,
//                     child: Stack(
//                       children: [
//                         PDFScreen(path: file!.path,),
//                         Positioned(
//                           top:ScreenSpace.bodyheight(context)*0.58,
//                           left:ScreenSpace.width(context)*0.7,
//                           child: Container(
//                             child: ElevatedButton(
//                               onPressed: (){
//                          Get.to(()=>PDFScreen(path:file!.path,isfullview: true,));
//                             }, child: Text("View",
//                             style: theme.textTheme.bodySmall?.copyWith(
//                               color: Colors.white
//                             ),
//                             )),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
// SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
