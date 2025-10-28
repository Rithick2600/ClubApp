// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, must_be_immutable

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Models/ServiceModels/BookModel/BookService.dart';
import 'package:clubapp/Models/ServiceModels/BookModel/GetBookMediaMap.dart';
import 'package:clubapp/Pages/PostingPages/BookCreation/Widgets/TitleBox.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/NewAppBar.dart';
import 'package:clubapp/Widgets/Photo_FilePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/UserDetails.dart';
import '../../../../Controllers/CreationController/BookCreation.dart';
import '../../../../Widgets/PathPDF.dart';
import 'package:material_tag_editor/tag_editor.dart';

class Bookcreations extends StatefulWidget {
  Bookcreations({super.key, required this.titles, this.data, this.media});
  final String titles;
  BookByPidm? data;
  List<BookMediaByPidm>? media;
  @override
  State<Bookcreations> createState() => _BookcreationsState();
}

class _BookcreationsState extends State<Bookcreations> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<BookCrtCon>().resetAll();
      if (widget.data != null && widget.media != null) {
        context.read<BookCrtCon>().mapValues(widget.data!, widget.media!);
      }
    });
  }

  @override
  void dispose() {
    //    context.read<BookCrtCon>().controller.dispose();
    super.dispose();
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
        ),
        body: Container(
            width: ScreenSpace.width(context),
            height: ScreenSpace.bodyheight(context),
            padding: Paddings.padding3(context),
            child: SingleChildScrollView(
              child: Form(
                key: context.read<BookCrtCon>().formkey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          controller:
                              context.read<BookCrtCon>().mycontroller[0],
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
                                  ?.copyWith(color: theme.primaryColor),
                              suffixIcon: IconButton(
                                color: theme.primaryColor,
                                onPressed: () {
                                  showDialog<void>(
                                      context: context,
                                      builder: (_) {
                                        return TitleBox();
                                      });
                                },
                                icon: Icon(Icons.arrow_downward),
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
                      fq.QuillProvider(
                        configurations: fq.QuillConfigurations(
                            controller: context.read<BookCrtCon>().controller),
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
                          height: ScreenSpace.bodyheight(context) * 0.15,
                          margin: EdgeInsets.all(10),
                          // padding: EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom:
                                      BorderSide(color: theme.primaryColor))),
                          child: fq.QuillProvider(
                            configurations: fq.QuillConfigurations(
                              controller: context.read<BookCrtCon>().controller,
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
                                  context.read<BookCrtCon>().editorFocusNode,

                              // true for view only mode
                            ),
                          )),

                      //                  Container(
                      //                 padding: EdgeInsets.all(10),
                      //                 child: TextFormField(
                      //                controller: context.read<BookCrtCon>().mycontroller[1],
                      //                   maxLines: 4,
                      //                  decoration: InputDecoration(
                      //                    focusedBorder: UnderlineInputBorder(
                      //                      borderSide: BorderSide(color: theme.primaryColor)
                      //                    ),
                      //                    enabledBorder: UnderlineInputBorder(
                      //                      borderSide: BorderSide(color: theme.primaryColor)
                      //                    ),
                      //                    border: UnderlineInputBorder(
                      //                      borderSide: BorderSide(color: theme.primaryColor)
                      //                    ),
                      //                    labelText:'Sub title',
                      //                    alignLabelWithHint: true,
                      //                    labelStyle:theme.textTheme.bodyMedium?.
                      //                    copyWith(
                      //                     color: theme.primaryColor
                      //                    )
                      //                  ),
                      //                   validator: (value) {
                      //                     if(value!.isEmpty){
                      //                       return "*Required";
                      //                     }
                      //                     return null;
                      //                   },
                      //                 ),
                      //               ),
                      // SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TagEditor(
                          length: context.read<BookCrtCon>().values.length,
                          // hasAddButton:false,
                          delimiters: [',', ' '],
                          hasAddButton: false,

                          inputDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Tags...',
                            hintStyle: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.primaryColor),
                            focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                            enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: theme.primaryColor)),
                          ),
                          onTagChanged: (newValue) {
                            setState(() {
                              context.read<BookCrtCon>().values.add(newValue);
                            });
                          },
                          tagBuilder: (context, index) => _Chip(
                            index: index,
                            label: context.read<BookCrtCon>().values[index],
                            onDeleted: context.read<BookCrtCon>().onDelete,
                          ),
                        ),
                      ),

                      SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                      //  context.read<BookCrtCon>().image== null?
                      Container(
                        padding: EdgeInsets.all(10),
                        child: TextFormField(
                          onTap: () async {
                            context.read<BookCrtCon>().getFiels(context);
                          },
                          controller:
                              context.read<BookCrtCon>().mycontroller[2],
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
                      SizedBox(
                        height: 10,
                      ),
                      // :
                      context.read<BookCrtCon>().selectedFiles.isEmpty
                          ? Container()
                          : SizedBox(
                              // color: Colors.red,
                              width: ScreenSpace.width(context),
                              height: ScreenSpace.bodyheight(context) * 0.15,
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: context
                                    .watch<BookCrtCon>()
                                    .selectedFiles
                                    .length,
                                itemBuilder: (BuildContext context, int index) {
                                  return context
                                          .watch<BookCrtCon>()
                                          .selectedFiles[index]
                                          .path
                                          .split('/')
                                          .last
                                          .toLowerCase()
                                          .contains("pdf")
                                      ? InkWell(
                                          onTap: () {
                                            print("object");
                                            Get.to(() => PDFFMPath(
                                                  url: context
                                                      .read<BookCrtCon>()
                                                      .selectedFiles[index]
                                                      .path,
                                                ));
                                          },
                                          child: Container(
                                            margin: EdgeInsets.symmetric(
                                                horizontal:
                                                    ScreenSpace.width(context) *
                                                        0.02),
                                            width: ScreenSpace.width(context) *
                                                0.3,
                                            decoration: BoxDecoration(
                                              border:
                                                  Border.all(color: Colors.red),
                                              color: Colors.red,
                                            ),
                                            child: Stack(
                                              children: [
                                                InkWell(
                                                    onTap: () {
                                                      Get.to(() => PDFFMPath(
                                                            url: context
                                                                .read<
                                                                    BookCrtCon>()
                                                                .selectedFiles[
                                                                    index]
                                                                .path,
                                                          ));
                                                    },
                                                    child: PDFFMPath(
                                                      url: context
                                                          .read<BookCrtCon>()
                                                          .selectedFiles[index]
                                                          .path,
                                                    )),
                                                InkWell(
                                                  onTap: () {
                                                    Get.to(() => PDFFMPath(
                                                        url: context
                                                            .read<BookCrtCon>()
                                                            .selectedFiles[
                                                                index]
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
                                                    // top: -5,
                                                    child: Container(
                                                      child: IconButton(
                                                          onPressed: () {
                                                            context
                                                                .read<
                                                                    BookCrtCon>()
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
                                          ),
                                        )
                                      : Stack(
                                          children: [
                                            InkWell(
                                                onTap: () {
                                                  Get.to(() => PhotofilePage(
                                                      context
                                                          .read<BookCrtCon>()
                                                          .selectedFiles[index],
                                                      []));
                                                },
                                                child: Image.file(
                                                  context
                                                      .read<BookCrtCon>()
                                                      .selectedFiles[index],
                                                  fit: BoxFit.cover,
                                                  width: ScreenSpace.width(
                                                          context) *
                                                      0.3,
                                                  height:
                                                      ScreenSpace.bodyheight(
                                                              context) *
                                                          0.15,
                                                )),
                                            Positioned(
                                                left:
                                                    ScreenSpace.width(context) *
                                                        0.175,
                                                top: -5,
                                                child: Container(
                                                  child: IconButton(
                                                      onPressed: () {
                                                        context
                                                            .read<BookCrtCon>()
                                                            .removeFiles(index);
                                                      },
                                                      icon: Icon(
                                                        Icons.remove_circle,
                                                        color: Colors.red[600],
                                                        size: ScreenSpace
                                                                .bodyheight(
                                                                    context) *
                                                            0.05,
                                                      )),
                                                )),
                                          ],
                                        );
                                },
                              ),
                            ),
                      SizedBox(height: 20),
                      widget.data == null
                          ? Column(
                              children: [
                                CustomBtn(
                                  label: 'Create New Book',
                                  onTap: () {
                                    context.read<BookCrtCon>().validateLogin(
                                        UserDetails.periodID, widget.data);
                                  },
                                  isclicked:
                                      context.watch<BookCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.02),
                              ],
                            )
                          : Column(
                              children: [
                                CustomBtn(
                                  label: 'Update Book',
                                  onTap: () {
                                    context.read<BookCrtCon>().validateLogin(
                                        UserDetails.periodID, widget.data);
                                    // context
                                    //     .read<BookCrtCon>()
                                    //     .validateUpdate(UserDetails.periodID, widget.data!);
                                  },
                                  isclicked:
                                      context.watch<BookCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Delete Book',
                                  onTap: () {
                                    showWarningDialog();
                                  },
                                  isclicked:
                                      context.watch<BookCrtCon>().delebtn,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Send Notifications',
                                  onTap: () {
                                    context
                                        .read<BookCrtCon>()
                                        .SendNotifications(widget.data!.id);
                                  },
                                  isclicked: context
                                      .watch<BookCrtCon>()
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
                      context.read<BookCrtCon>().deletebookApi(widget.data!.id);
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.onDeleted,
    required this.index,
  });

  final String label;
  final ValueChanged<int> onDeleted;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Chip(
      labelPadding: const EdgeInsets.only(left: 8.0),
      label: Text(label),
      deleteIcon: const Icon(
        Icons.close,
        size: 18,
      ),
      onDeleted: () {
        onDeleted(index);
      },
    );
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
