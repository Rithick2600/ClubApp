// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, use_build_context_synchronously, must_be_immutable

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Models/ServiceModels/EventModel/GetEventModel.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/NetworkThumnail.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Controllers/Common/CommonModels/MediaFiles.dart';
import '../../../../Controllers/CreationController/EventCreatcont.dart';
import '../../../../Widgets/NewAppBar.dart';
import '../../../../Widgets/PathPDF.dart';
import '../../../../Widgets/Photo_FilePage.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;

class Eventcreations extends StatefulWidget {
  Eventcreations({super.key, required this.titles, this.selectedList});
  final String titles;
  EventPostView? selectedList;
  @override
  State<Eventcreations> createState() => _BookcreationsState();
}

class _BookcreationsState extends State<Eventcreations> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<EventCrtCon>().resetAll();
      if (widget.selectedList != null) {
        context.read<EventCrtCon>().mapValues(widget.selectedList!);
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
                key: context.read<EventCrtCon>().formkey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<EventCrtCon>().mycontroller[0],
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
                      //  controller: context.read<EventCrtCon>().mycontroller[1],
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
                      fq.QuillProvider(
                        configurations: fq.QuillConfigurations(
                            controller: context.read<EventCrtCon>().controller),
                        child: fq.QuillToolbar(
                          configurations: fq.QuillToolbarConfigurations(
                            
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            // toolbarSectionSpacing
                            buttonOptions: fq.QuillToolbarButtonOptions(
                              codeBlock: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                                            
                              listBullets: fq.QuillToolbarToggleStyleButtonOptions(
                                 iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)
                              ),
                              listNumbers: fq.QuillToolbarToggleStyleButtonOptions(
                                 iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)
                              ),
                              
                              toggleCheckList: fq.QuillToolbarToggleCheckListButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              italic: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              quote: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              direction: fq.QuillToolbarToggleStyleButtonOptions( iconTheme:
                                        fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                              
                                indentDecrease: fq.QuillToolbarIndentButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                indentIncrease: fq.QuillToolbarIndentButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                inlineCode:
                                    fq.QuillToolbarToggleStyleButtonOptions(
                                        iconTheme: fq.QuillIconTheme(
                                            iconUnselectedColor: Colors.black)),
                                search: fq.QuillToolbarSearchButtonOptions(
                                    iconTheme: fq.QuillIconTheme(
                                        iconUnselectedColor: Colors.black)),
                                selectAlignmentButtons:
                                    fq.QuillToolbarSelectAlignmentButtonOptions(
                                        iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                selectHeaderStyleButtons: fq.QuillToolbarSelectHeaderStyleButtonsOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                small: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                strikeThrough: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                subscript: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                superscript: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                bold: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                clearFormat: fq.QuillToolbarClearFormatButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                fontSize: fq.QuillToolbarFontSizeButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                fontFamily: fq.QuillToolbarFontFamilyButtonOptions(
                                  // overrideTooltipByFontFamily:true,
                                  // labelOverflow : TextOverflow.visible,
                                // attribute : fq.Attribute.font,
                                // renderFontFamilies: true,
                                iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                redoHistory: fq.QuillToolbarHistoryButtonOptions(isUndo: false, iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                undoHistory: fq.QuillToolbarHistoryButtonOptions(isUndo: true, iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                underLine: fq.QuillToolbarToggleStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                linkStyle: fq.QuillToolbarLinkStyleButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                color: fq.QuillToolbarColorButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
                                backgroundColor: fq.QuillToolbarColorButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black))),
                            customButtons: [
                              fq.QuillToolbarCustomButtonOptions(
                                // iconColor: Colors.amber,
                                iconTheme: fq.QuillIconTheme(
                                    iconUnselectedColor: Colors.black),
                              ),
                            ],

                            sectionDividerColor: Colors.red,
                            multiRowsDisplay: false,
                          ),
                        ),
                      ),
                      //  SizedBox(height: ScreenSpace.bodyheight(context) * 0.015),
                      //   Container(
                      //     padding: EdgeInsets.symmetric(horizontal:
                      //     ScreenSpace.width(context)*0.02
                      //     ),
                      //     child: Text("Subtile",
                      //     style: theme.textTheme.bodySmall?.copyWith(
                      //       color: theme.primaryColor
                      //     ),
                      //     textAlign: TextAlign.left,
                      //     ),
                      //   ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
                      Container(
                        width: ScreenSpace.width(context),
                        height: ScreenSpace.bodyheight(context) * 0.15,
                        // padding: EdgeInsets.symmetric(horizontal: 20),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(color: theme.primaryColor))),
                        child: fq.QuillProvider(
                          configurations: fq.QuillConfigurations(
                            controller: context.read<EventCrtCon>().controller,
                          ),
                          child: fq.QuillEditor(
                            configurations: fq.QuillEditorConfigurations(
                              scrollable: true,
                              padding: EdgeInsets.all(5),
                              autoFocus: false,
                              expands: false,
                              placeholder: "Subtile",
                              readOnly: false,
                            ),

                            scrollController: ScrollController(),
                            focusNode:
                                context.read<EventCrtCon>().editorFocusNode,

                            // true for view only mode
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<EventCrtCon>().showDate(context, 2);
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[2],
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
                              labelText: 'Event Start date',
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
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<EventCrtCon>().showTime(context, 3);
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[3],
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
                              labelText: 'Event Start Time',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.access_time,
                                color: theme.primaryColor,
                              )),
                          // validator: (value) {
                          //   if(value!.isEmpty){
                          //       return "*Required";
                          //   }
                          //   return null;
                          // },
                        ),
                      ),

                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<EventCrtCon>().showDate(context, 7);
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[7],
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
                              labelText: 'Event End date',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.calendar_month_outlined,
                                color: theme.primaryColor,
                              )),
                          // validator: (value) {
                          //   if (value!.isEmpty) {
                          //     return "*Required";
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<EventCrtCon>().showTime(context, 8);
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[8],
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
                              labelText: 'Event End Time',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.access_time,
                                color: theme.primaryColor,
                              )),
                          validator: (value) {
                            if (value!.isNotEmpty &&
                                context
                                    .read<EventCrtCon>()
                                    .mycontroller[7]
                                    .text
                                    .isEmpty) {
                              return "*Required Event End Date";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            String data = context
                                .read<EventCrtCon>()
                                .mycontroller[2]
                                .text;
                            if (context
                                .read<EventCrtCon>()
                                .mycontroller[2]
                                .text
                                .isEmpty) {
                              Get.defaultDialog(
                                  title: 'Alert',
                                  middleText: 'Choose Event date first...!!');
                              return;
                            } else {
                              context.read<EventCrtCon>().showDate(
                                  context,
                                  4,
                                  DateTime.parse(context
                                      .read<EventCrtCon>()
                                      .config
                                      .updateDateTime(context
                                          .read<EventCrtCon>()
                                          .mycontroller[2]
                                          .text)));
                            }
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[4],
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
                              labelText: 'Last Register date',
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
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {},
                          controller:
                              context.read<EventCrtCon>().mycontroller[5],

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
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {},
                          controller:
                              context.read<EventCrtCon>().mycontroller[6],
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
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //    //  context.read<EventCrtCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<EventCrtCon>().mycontroller[7],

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
                      //                      SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //    //  context.read<EventCrtCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<EventCrtCon>().mycontroller[8],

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
                      //    //  context.read<EventCrtCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<EventCrtCon>().mycontroller[9],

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
                      //    //  context.read<EventCrtCon>().image== null?
                      //     Container(
                      // padding: EdgeInsets.all(10),
                      // child: TextFormField(
                      // onTap: ()async{

                      // },
                      //   controller: context.read<EventCrtCon>().mycontroller[10],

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
                      //    SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      //    //  context.read<EventCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<EventCrtCon>().getFiels(context);
                          },
                          controller:
                              context.read<EventCrtCon>().mycontroller[11],
                          readOnly: true,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: Colors.white),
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
                              labelText: 'Attachments',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: Icon(
                                Icons.photo_camera_back,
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
                      widget.selectedList == null
                          ? Container()
                          : widget.selectedList!.eventsMediaMaps.isEmpty
                              ? Container()
                              : SizedBox(height: 16.0),

                      widget.selectedList == null
                          ? Container()
                          : widget.selectedList!.eventsMediaMaps.isEmpty
                              ? Container()
                              : SizedBox(
                                  width: ScreenSpace.width(context),
                                  height:
                                      ScreenSpace.bodyheight(context) * 0.15,
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemCount: context
                                                .watch<EventCrtCon>()
                                                .selectedList !=
                                            null
                                        ? context
                                            .watch<EventCrtCon>()
                                            .selectedList!
                                            .eventsMediaMaps
                                            .length
                                        : 0,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal:
                                                ScreenSpace.width(context) *
                                                    0.02),
                                        width: ScreenSpace.width(context) * 0.3,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: context
                                                            .read<EventCrtCon>()
                                                            .selectedList!
                                                            .eventsMediaMaps[
                                                                index]
                                                            .isSelected ==
                                                        1
                                                    ? Colors.red
                                                    : Colors.white),
                                            color: Colors.white),
                                        child: context
                                                    .read<EventCrtCon>()
                                                    .selectedList!
                                                    .eventsMediaMaps[index]
                                                    .mediaType ==
                                                2
                                            ? InkWell(
                                                onTap: () {
                                                  //   st((){
                                                  // context
                                                  //     .watch<EventCrtCon>()
                                                  //     .selectMedia2(context
                                                  //         .read<EventCrtCon>()
                                                  //         .selectedList!
                                                  //         .eventsMediaMaps[index]);

                                                  // });
                                                  //  context.watch<EventCrtCon>().selectMedia(index);
                                                  //  Get.to(()=>VideoPlayerPage(filePath: context.read<EventCrtCon>().projectMedialist[index].mediaUrl,));
                                                },
                                                child: Stack(
                                                  children: [
                                                    ThumnailPageNetwork(
                                                      url: context
                                                          .read<EventCrtCon>()
                                                          .selectedList!
                                                          .eventsMediaMaps[
                                                              index]
                                                          .mediaUrl,
                                                    ),
                                                    Positioned(
                                                        left: ScreenSpace.width(
                                                                context) *
                                                            0.18,
                                                        top: -5,
                                                        child: Container(
                                                          child: IconButton(
                                                              onPressed: () {
                                                                context
                                                                    .read<
                                                                        EventCrtCon>()
                                                                    .removeFilesExis(
                                                                        index);
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_circle,
                                                                color: Colors
                                                                    .red[600],
                                                                size: ScreenSpace
                                                                        .bodyheight(
                                                                            context) *
                                                                    0.05,
                                                              )),
                                                        )),
                                                  ],
                                                ))
                                            : context
                                                        .watch<EventCrtCon>()
                                                        .selectedList!
                                                        .eventsMediaMaps[index]
                                                        .mediaType ==
                                                    1
                                                ? Stack(
                                                    children: [
                                                      PDFViewerFromUrl(
                                                        url: context
                                                            .read<EventCrtCon>()
                                                            .selectedList!
                                                            .eventsMediaMaps[
                                                                index]
                                                            .mediaUrl,
                                                        appbarreq: false,
                                                        title: 'Event',
                                                      ),
                                                      // NetworkPDF(url:context.read<EventCrtCon>().selectedList!.eventsMediaMaps[index].mediaUrl),
                                                      InkWell(
                                                        onTap: () {
                                                          // List<MediaFiles> urls = [];
                                                          //   st((){
                                                          //              for(int i=0; i<context
                                                          //                   .read<
                                                          //                       EventControler>()
                                                          //                   .selectedList!
                                                          //                   .eventsMediaMaps.length; i++){
                                                          //   urls.add(MediaFiles(
                                                          //     mediaType: context
                                                          //                   .read<
                                                          //                       EventControler>()
                                                          //                   .selectedList!
                                                          //                   .eventsMediaMaps[i].mediaType,
                                                          //      mediaUrl: context
                                                          //                   .read<
                                                          //                       EventControler>()
                                                          //                   .selectedList!
                                                          //                   .eventsMediaMaps[i].mediaUrl));
                                                          // }

                                                          //              context
                                                          //               .read<EventCrtCon>()
                                                          //               .gotoMedia(urls);
                                                          context
                                                              .read<
                                                                  EventCrtCon>()
                                                              .gotoviePage(context
                                                                  .read<
                                                                      EventCrtCon>()
                                                                  .selectedList!
                                                                  .eventsMediaMaps[index]);
                                                          // context
                                                          //     .read<
                                                          //         EventCrtCon>()
                                                          //     .selectMedia(index);
                                                        },
                                                        child: Container(
                                                          width:
                                                              ScreenSpace.width(
                                                                      context) *
                                                                  0.3,
                                                          height: ScreenSpace
                                                                  .bodyheight(
                                                                      context) *
                                                              0.15,
                                                          // color: Colors.red,
                                                        ),
                                                      ),
                                                      Positioned(
                                                          left:
                                                              ScreenSpace.width(
                                                                      context) *
                                                                  0.18,
                                                          top: -5,
                                                          child: Container(
                                                            child: IconButton(
                                                                onPressed: () {
                                                                  context
                                                                      .read<
                                                                          EventCrtCon>()
                                                                      .removeFilesExis(
                                                                          index);
                                                                },
                                                                icon: Icon(
                                                                  Icons
                                                                      .remove_circle,
                                                                  color: Colors
                                                                      .red[600],
                                                                  size: ScreenSpace
                                                                          .bodyheight(
                                                                              context) *
                                                                      0.05,
                                                                )),
                                                          )),
                                                    ],
                                                  )
                                                : InkWell(
                                                    onTap: () {
                                                      List<MediaFiles> urls =
                                                          [];
                                                      //   st((){
                                                      for (int i = 0;
                                                          i <
                                                              context
                                                                  .read<
                                                                      EventCrtCon>()
                                                                  .selectedList!
                                                                  .eventsMediaMaps
                                                                  .length;
                                                          i++) {
                                                        if (!context
                                                            .read<EventCrtCon>()
                                                            .selectedList!
                                                            .eventsMediaMaps[i]
                                                            .mediaUrl
                                                            .toString()
                                                            .toLowerCase()
                                                            .contains('pdf')) {
                                                          urls.add(MediaFiles(
                                                              mediaType: context
                                                                  .read<
                                                                      EventCrtCon>()
                                                                  .selectedList!
                                                                  .eventsMediaMaps[
                                                                      i]
                                                                  .mediaType,
                                                              mediaUrl: context
                                                                  .read<
                                                                      EventCrtCon>()
                                                                  .selectedList!
                                                                  .eventsMediaMaps[
                                                                      i]
                                                                  .mediaUrl));
                                                        }
                                                      }

                                                      context
                                                          .read<EventCrtCon>()
                                                          .gotoMedia(urls);
                                                      // context
                                                      //     .read<EventCrtCon>()
                                                      //     .gotoviePage(context
                                                      //         .read<EventCrtCon>()
                                                      //         .selectedList!
                                                      //         .eventsMediaMaps[index]);

                                                      //    context.read<EventCrtCon>().selectMedia(index);
                                                      //  Get.to(()=>PhotofilePageNetwork(url: context.read<EventCrtCon>().projectMedialist[index].mediaUrl,
                                                      // ));
                                                    },
                                                    child: Stack(
                                                      children: [
                                                        Image.network(
                                                          context
                                                              .read<
                                                                  EventCrtCon>()
                                                              .selectedList!
                                                              .eventsMediaMaps[
                                                                  index]
                                                              .mediaUrl,
                                                          fit: BoxFit.cover,
                                                          width:
                                                              ScreenSpace.width(
                                                                      context) *
                                                                  0.3,
                                                          height: ScreenSpace
                                                                  .bodyheight(
                                                                      context) *
                                                              0.15,
                                                        ),
                                                        Positioned(
                                                            left: ScreenSpace
                                                                    .width(
                                                                        context) *
                                                                0.18,
                                                            top: -5,
                                                            child: Container(
                                                              child: IconButton(
                                                                  onPressed:
                                                                      () {
                                                                    context
                                                                        .read<
                                                                            EventCrtCon>()
                                                                        .removeFilesExis(
                                                                            index);
                                                                  },
                                                                  icon: Icon(
                                                                    Icons
                                                                        .remove_circle,
                                                                    color: Colors
                                                                            .red[
                                                                        600],
                                                                    size: ScreenSpace.bodyheight(
                                                                            context) *
                                                                        0.05,
                                                                  )),
                                                            )),
                                                      ],
                                                    )),
                                      );
                                    },
                                  ),
                                ),
                      widget.selectedList != null ? Divider() : Container(),
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      // :
                      context.read<EventCrtCon>().files.isEmpty
                          ? Container()
                          : SizedBox(
                              // color: Colors.red,
                              width: ScreenSpace.width(context),
                              height: ScreenSpace.bodyheight(context) * 0.15,
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    context.watch<EventCrtCon>().files.length,
                                itemBuilder: (BuildContext context, int index) {
                                  var fileimg =
                                      context.watch<EventCrtCon>().files[index];
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal:
                                            ScreenSpace.width(context) * 0.02),
                                    width: ScreenSpace.width(context) * 0.3,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.red),
                                      color: Colors.white,
                                    ),
                                    child: context
                                            .watch<EventCrtCon>()
                                            .files[index]
                                            .path
                                            .split('/')
                                            .last
                                            .toLowerCase()
                                            .contains("pdf")
                                        ? Stack(
                                            children: [
                                              PDFFMPath(
                                                url: context
                                                    .read<EventCrtCon>()
                                                    .files[index]
                                                    .path,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  print("object");
                                                  Get.to(() => PDFFMPath(
                                                      url: context
                                                          .read<EventCrtCon>()
                                                          .files[index]
                                                          .path,
                                                      appbarreq: true));
                                                },
                                                child: Container(
                                                  width: ScreenSpace.width(
                                                          context) *
                                                      0.3,
                                                  height:
                                                      ScreenSpace.bodyheight(
                                                              context) *
                                                          0.15,
                                                  // color: Colors.red,
                                                ),
                                              ),
                                              Positioned(
                                                  left: ScreenSpace.width(
                                                          context) *
                                                      0.18,
                                                  top: -5,
                                                  child: Container(
                                                    child: IconButton(
                                                        onPressed: () {
                                                          context
                                                              .read<
                                                                  EventCrtCon>()
                                                              .removeFiles(
                                                                  index);
                                                        },
                                                        icon: Icon(
                                                          Icons.remove_circle,
                                                          color:
                                                              Colors.red[600],
                                                          size: ScreenSpace
                                                                  .bodyheight(
                                                                      context) *
                                                              0.05,
                                                        )),
                                                  )),
                                            ],
                                          )
                                        //
                                        : Stack(
                                            children: [
                                              Image.file(
                                                fileimg,
                                                fit: BoxFit.cover,
                                                width:
                                                    ScreenSpace.width(context) *
                                                        0.3,
                                                height: ScreenSpace.bodyheight(
                                                        context) *
                                                    0.15,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  Get.to(() => PhotofilePage(
                                                      fileimg, []));
                                                },
                                                child: Container(),
                                              ),
                                              Positioned(
                                                  left: ScreenSpace.width(
                                                          context) *
                                                      0.18,
                                                  top: -5,
                                                  child: Container(
                                                    child: IconButton(
                                                        onPressed: () {
                                                          context
                                                              .read<
                                                                  EventCrtCon>()
                                                              .removeFiles(
                                                                  index);
                                                        },
                                                        icon: Icon(
                                                          Icons.remove_circle,
                                                          color:
                                                              Colors.red[600],
                                                          size: ScreenSpace
                                                                  .bodyheight(
                                                                      context) *
                                                              0.05,
                                                        )),
                                                  )),
                                            ],
                                          ),
                                  );
                                },
                              ),
                            ),
                      SizedBox(
                        height: 10,
                      ),
                      widget.selectedList == null
                          ? Column(
                              children: [
                                CustomBtn(
                                  label: 'Create New Event',
                                  onTap: () async {
                                    // int? periodid = await HelperFunctions.getPeriodID();
                                    context
                                        .read<EventCrtCon>()
                                        .validateLogin(UserDetails.periodID);
                                  },
                                  isclicked:
                                      context.watch<EventCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.02),
                              ],
                            )
                          : Column(
                              children: [
                                CustomBtn(
                                  label: 'Update Event',
                                  onTap: () async {
                                    // int? periodid = await HelperFunctions.getPeriodID();
                                    context.read<EventCrtCon>().validateUpdate(
                                        UserDetails.periodID,
                                        widget.selectedList!,
                                        widget.selectedList!.eventsMediaMaps);
                                  },
                                  isclicked:
                                      context.watch<EventCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Delete Event',
                                  onTap: () async {
                                    showWarningDialog();
                                  },
                                  isclicked:
                                      context.watch<EventCrtCon>().delebtn,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Send Notifications',
                                  onTap: () {
                                    context
                                        .read<EventCrtCon>()
                                        .SendNotifications(
                                            widget.selectedList!.id);
                                  },
                                  isclicked: context
                                      .watch<EventCrtCon>()
                                      .isclickednotify,
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.02),
                              ],
                            ),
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
                      context
                          .read<EventCrtCon>()
                          .deleteEventApi(widget.selectedList!.id);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
} // ? pdf viewer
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
