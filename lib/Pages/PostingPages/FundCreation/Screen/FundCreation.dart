// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/FundModel.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/UserDetails.dart';
import '../../../../Controllers/CreationController/FundRaiscon.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;

import '../../../../Widgets/NewAppBar.dart';
import '../../../../Widgets/Photo_FilePage.dart';

class Fundcreations extends StatefulWidget {
  const Fundcreations({super.key, required this.titles, this.selectedFunP});
  final String titles;
  final FundByPidm? selectedFunP;

  @override
  State<Fundcreations> createState() => _FundcreationsState();
}

class _FundcreationsState extends State<Fundcreations> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<FundRaisCrtCon>().resetAll();
      if (widget.selectedFunP != null) {
        context.read<FundRaisCrtCon>().mapValues(widget.selectedFunP!);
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
        ), //() { }
        body: Container(
            width: ScreenSpace.width(context),
            height: ScreenSpace.bodyheight(context),
            padding: Paddings.padding3(context),
            child: SingleChildScrollView(
              child: Form(
                key: context.read<FundRaisCrtCon>().formkey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<FundRaisCrtCon>().mycontroller[0],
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
                      // Container(
                      //     padding: EdgeInsets.all(10),
                      //     child: TextFormField(
                      //    controller: context.read<FundRaisCrtCon>().mycontroller[1],
                      //      maxLines: 12,
                      //      decoration: InputDecoration(
                      //        focusedBorder: UnderlineInputBorder(
                      //          borderSide: BorderSide(color: theme.primaryColor)
                      //        ),
                      //        enabledBorder: UnderlineInputBorder(
                      //          borderSide: BorderSide(color: theme.primaryColor)
                      //        ),
                      //        border: UnderlineInputBorder(
                      //          borderSide: BorderSide(color: theme.primaryColor)
                      //        ),
                      //        labelText:'Content',
                      //        alignLabelWithHint: true,
                      //        labelStyle:theme.textTheme.bodyMedium?.
                      //        copyWith(
                      //         color: theme.primaryColor
                      //        )
                      //      ),
                      //       validator: (value) {
                      //         if(value!.isEmpty){
                      // return "*Required";
                      //         }
                      //         return null;
                      //       },
                      //     ),
                      //   ),
                      fq.QuillProvider(
                        configurations: fq.QuillConfigurations(
                            controller:
                                context.read<FundRaisCrtCon>().controller),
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
                                fontFamily: fq.QuillToolbarFontFamilyButtonOptions(iconTheme: fq.QuillIconTheme(iconUnselectedColor: Colors.black)),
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
                      // SizedBox(height: ScreenSpace.bodyheight(context) * 0.015),
                      // Container(
                      //   padding: EdgeInsets.symmetric(horizontal:
                      //   ScreenSpace.width(context)*0.02
                      //   ),
                      //   child: Text("Subtile",
                      //   style: theme.textTheme.bodySmall?.copyWith(
                      //     color: theme.primaryColor
                      //   ),
                      //   textAlign: TextAlign.left,
                      //   ),
                      // ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
                      Container(
                        width: ScreenSpace.width(context),
                        height: ScreenSpace.bodyheight(context) * 0.2,
                        // padding: EdgeInsets.symmetric(horizontal: 20),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: context
                                                .read<FundRaisCrtCon>()
                                                .descriptionisEmpty ==
                                            true
                                        ? Colors.red
                                        : theme.primaryColor))),
                        child: fq.QuillProvider(
                          configurations: fq.QuillConfigurations(
                            controller:
                                context.read<FundRaisCrtCon>().controller,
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
                                context.read<FundRaisCrtCon>().editorFocusNode,

                            // true for view only mode
                          ),
                        ),
                      ),
                      Container(
                        child: Text(
                          context.read<FundRaisCrtCon>().descriptionisEmpty ==
                                  true
                              ? '  *Required'
                              : '',
                          style: context
                                      .read<FundRaisCrtCon>()
                                      .descriptionisEmpty ==
                                  true
                              ? theme.textTheme.bodySmall
                                  ?.copyWith(color: Colors.red)
                              : theme.textTheme.bodySmall
                                  ?.copyWith(color: Colors.red),
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<FundRaisCrtCon>().mycontroller[2],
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
                              labelText: 'Target',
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
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<FundRaisCrtCon>().mycontroller[5],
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
                              labelText: 'Donation Id',
                              labelStyle: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor)),
                          // validator: (value) {
                          //   if (value!.isEmpty) {
                          //     return "*Required";
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () {
                            context.read<FundRaisCrtCon>().showDate(context, 3);
                          },
                          controller:
                              context.read<FundRaisCrtCon>().mycontroller[3],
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
                              labelText: 'End Date',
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

                      //  context.read<FundRaisCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<FundRaisCrtCon>().getFiels(context);
                          },
                          controller:
                              context.read<FundRaisCrtCon>().mycontroller[4],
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
                          // validator: (value) {
                          //   if(value!.isEmpty){
                          //       return "*Required";
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      // :
                      context.read<FundRaisCrtCon>().files.isEmpty
                          ? Container()
                          : SizedBox(
                              // color: Colors.red,
                              width: ScreenSpace.width(context),
                              height: ScreenSpace.bodyheight(context) * 0.15,
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: context
                                    .watch<FundRaisCrtCon>()
                                    .files
                                    .length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal:
                                            ScreenSpace.width(context) * 0.02),
                                    width: ScreenSpace.width(context) * 0.3,
                                    decoration: BoxDecoration(
                                        border: Border.all(color: Colors.red),
                                        color: Colors.white),
                                    child: (context
                                                .watch<FundRaisCrtCon>()
                                                .files[index]
                                                .path
                                                .split('/')
                                                .last
                                                .toLowerCase()
                                                .contains("png") ||
                                            context
                                                .watch<FundRaisCrtCon>()
                                                .files[index]
                                                .path
                                                .split('/')
                                                .last
                                                .toLowerCase()
                                                .contains("jpg") ||
                                            context
                                                .watch<FundRaisCrtCon>()
                                                .files[index]
                                                .path
                                                .split('/')
                                                .last
                                                .toLowerCase()
                                                .contains("jpeg") ||
                                            context
                                                .watch<FundRaisCrtCon>()
                                                .files[index]
                                                .path
                                                .split('/')
                                                .last
                                                .toLowerCase()
                                                .contains("webp"))
                                        ? InkWell(
                                            onTap: () {
                                              Get.to(() => PhotofilePage(
                                                  context
                                                      .read<FundRaisCrtCon>()
                                                      .files[index],
                                                  []));
                                            },
                                            child: Stack(
                                              children: [
                                                Image.file(
                                                  context
                                                      .read<FundRaisCrtCon>()
                                                      .files[index],
                                                  fit: BoxFit.cover,
                                                  width: ScreenSpace.width(
                                                          context) *
                                                      0.3,
                                                  height:
                                                      ScreenSpace.bodyheight(
                                                              context) *
                                                          0.15,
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
                                                                    FundRaisCrtCon>()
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
                                            ))
                                        : Container(
                                            color: Colors.white,
                                            // alignment: Alignment.center,
                                            child: Stack(
                                              children: [
                                                Center(
                                                  child: Text(
                                                    "Not Supported format",
                                                    style: theme
                                                        .textTheme.bodyMedium,
                                                    textAlign: TextAlign.center,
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
                                                                    FundRaisCrtCon>()
                                                                .removeFiles(
                                                                    index);
                                                          },
                                                          icon: Icon(
                                                            // Icons.close_sharp,
                                                            Icons.remove_circle,
                                                            // Icons.remove,
                                                            color: Colors.red,
                                                            size: ScreenSpace
                                                                    .bodyheight(
                                                                        context) *
                                                                0.05,
                                                          )),
                                                    )),
                                              ],
                                            ),
                                          ),
                                  );
                                },
                              ),
                            ),
                      SizedBox(
                        height: 10,
                      ),
                      widget.selectedFunP == null
                          ? Column(
                              children: [
                                CustomBtn(
                                  label: 'Create New Fund',
                                  onTap: () {
                                    context
                                        .read<FundRaisCrtCon>()
                                        .validateLogin(UserDetails.periodID);
                                  },
                                  isclicked:
                                      context.watch<FundRaisCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.02),
                              ],
                            )
                          : Column(
                              children: [
                                CustomBtn(
                                  label: 'Update Fund',
                                  onTap: () {
                                    context
                                        .read<FundRaisCrtCon>()
                                        .validateUpdate(UserDetails.periodID,
                                            widget.selectedFunP!);
                                  },
                                  isclicked:
                                      context.watch<FundRaisCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                widget.selectedFunP!.paidAmt < 1
                                    ? Column(
                                        children: [
                                          CustomBtn(
                                            label: 'Delete Fund',
                                            onTap: () {
                                              showWarningDialog();
                                              //
                                            },
                                            isclicked: context
                                                .watch<FundRaisCrtCon>()
                                                .isclickeddelete,
                                          ),
                                          SizedBox(
                                              height: ScreenSpace.bodyheight(
                                                      context) *
                                                  0.015),
                                        ],
                                      )
                                    : Container(),
                                CustomBtn(
                                  label: 'Send Notifications',
                                  onTap: () {
                                    context
                                        .read<FundRaisCrtCon>()
                                        .SendNotifications(
                                            widget.selectedFunP!.id);
                                  },
                                  isclicked: context
                                      .watch<FundRaisCrtCon>()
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
                          .read<FundRaisCrtCon>()
                          .deleteFundApi(widget.selectedFunP!.id);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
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
