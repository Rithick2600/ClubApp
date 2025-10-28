// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace, prefer_typing_uninitialized_variables

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/GetProjectMediaModel.dart';
import 'package:clubapp/Models/ServiceModels/ProjectModel/GetProjectModel.dart';
import 'package:clubapp/Pages/PostingPages/ProjectCreation/Widgets/ProjectTitle.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/VideoPlayer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../../Constant/UserDetails.dart';
import '../../../../Controllers/CreationController/ProjectCreation.dart';
import '../../../../Models/ServiceModels/FundModel/FundModel.dart';
import '../../../../Widgets/NewAppBar.dart';
import '../../../../Widgets/PathPDF.dart';
import '../../../../Widgets/Photo_FilePage.dart';
import '../../../../Widgets/ThumnailPage.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;

class Projectcreations extends StatefulWidget {
  Projectcreations(
      {super.key,
      required this.titles,
      this.fund,
      this.media,
      this.selectedMediaProject});
  final String titles;
  final FundByPidm? fund;
  ProjectByPidm? selectedMediaProject;
  List<ProjectMediaMap>? media;
  @override
  State<Projectcreations> createState() => _BookcreationsState();
}

class _BookcreationsState extends State<Projectcreations> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProjectCrtCon>().resetAll();
      if (widget.fund != null) {
        context.read<ProjectCrtCon>().funcTOProject(widget.fund!);
      }
      if (widget.selectedMediaProject != null && widget.media != null) {
        context
            .read<ProjectCrtCon>()
            .mapValues(widget.selectedMediaProject!, widget.media!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        // resizeToAvoidBottomInset: true,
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
                key: context.read<ProjectCrtCon>().formkey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[0],
                                textCapitalization:
                                    TextCapitalization.sentences,
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    labelText: 'Title',
                                    labelStyle: theme.textTheme.bodyMedium
                                        ?.copyWith(color: theme.primaryColor),
                                    suffixIcon: IconButton(
                                      color: theme.primaryColor,
                                      onPressed: () {
                                        showDialog<void>(
                                            context: context,
                                            builder: (_) {
                                              return ProjectTitleBox();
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
                            SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.01),
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[1],
                                textCapitalization:
                                    TextCapitalization.sentences,
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    alignLabelWithHint: true,
                                    labelText: 'Sub title',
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
                            SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.01),
                            // Rich text
                            fq.QuillProvider(
                              configurations: fq.QuillConfigurations(
                                  controller:
                                      context.read<ProjectCrtCon>().controller),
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
                            SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.03),

                            Container(
                              width: ScreenSpace.width(context),
                              height: ScreenSpace.bodyheight(context) * 0.18,
                              margin: EdgeInsets.all(10),
                              // padding: EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: context
                                                      .read<ProjectCrtCon>()
                                                      .descriptionisEmpty ==
                                                  true
                                              ? Colors.red
                                              : theme.primaryColor))),
                              child: fq.QuillProvider(
                                configurations: fq.QuillConfigurations(
                                  controller:
                                      context.read<ProjectCrtCon>().controller,
                                ),
                                child: fq.QuillEditor(
                                  configurations: fq.QuillEditorConfigurations(
                                    scrollable: true,
                                    padding: EdgeInsets.all(5),
                                    autoFocus: false,
                                    expands: false,
                                    placeholder: "Description",
                                    readOnly: false,
                                  ),

                                  scrollController: ScrollController(),
                                  focusNode: context
                                      .read<ProjectCrtCon>()
                                      .editorFocusNode,

                                  // true for view only mode
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                context
                                            .read<ProjectCrtCon>()
                                            .descriptionisEmpty ==
                                        true
                                    ? '  *Required'
                                    : '',
                                style: context
                                            .read<ProjectCrtCon>()
                                            .descriptionisEmpty ==
                                        true
                                    ? theme.textTheme.bodySmall
                                        ?.copyWith(color: Colors.red)
                                    : theme.textTheme.bodySmall
                                        ?.copyWith(color: Colors.red),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                onTap: () async {
                                  context
                                      .read<ProjectCrtCon>()
                                      .showDate(context, 2);
                                },
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[2],
                                readOnly: true,
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    labelText: 'Project date',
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
                            SizedBox(
                                height: ScreenSpace.bodyheight(context) * 0.01),
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[4],
                                //  textCapitalization: TextCapitalization.words,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    labelText: 'Amount',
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
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[5],
                                textCapitalization: TextCapitalization.words,
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    labelText: 'No of beneficials',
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
                            SizedBox(
                              height: 10,
                            ),
                            //  context.read<ProjectCrtCon>().image== null?
                            Container(
                              padding: EdgeInsets.all(10),
                              child: TextFormField(
                                onTap: () async {
                                  context
                                      .read<ProjectCrtCon>()
                                      .getFiels(context);
                                },
                                controller: context
                                    .read<ProjectCrtCon>()
                                    .mycontroller[3],
                                readOnly: true,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: Colors.white),
                                decoration: InputDecoration(
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: theme.primaryColor)),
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
                            context.read<ProjectCrtCon>().selectedFiles.isEmpty
                                ? Container()
                                : Container(
                                    // color: Colors.red,
                                    width: ScreenSpace.width(context),
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.15,
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: context
                                          .watch<ProjectCrtCon>()
                                          .selectedFiles
                                          .length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal:
                                                  ScreenSpace.width(context) *
                                                      0.02),
                                          width:
                                              ScreenSpace.width(context) * 0.3,
                                          decoration: BoxDecoration(
                                              border:
                                                  Border.all(color: Colors.red),
                                              color: Colors.white),
                                          child: context
                                                  .watch<ProjectCrtCon>()
                                                  .selectedFiles[index]
                                                  .path
                                                  .split('/')
                                                  .last
                                                  .toLowerCase()
                                                  .contains("mp4")
                                              ? Stack(
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        Get.to(() =>
                                                            VideoPlayerPage(
                                                              filePath: context
                                                                  .read<
                                                                      ProjectCrtCon>()
                                                                  .selectedFiles[
                                                                      index]
                                                                  .path,
                                                            ));
                                                      },
                                                      child: ThumnailPage(
                                                        filePath: context
                                                            .read<
                                                                ProjectCrtCon>()
                                                            .selectedFiles[
                                                                index]
                                                            .path,
                                                      ),
                                                    ),
                                                    Positioned(
                                                        left: ScreenSpace.width(
                                                                context) *
                                                            0.175,
                                                        top: -5,
                                                        child: Container(
                                                          child: IconButton(
                                                              onPressed: () {
                                                                context
                                                                    .read<
                                                                        ProjectCrtCon>()
                                                                    .removeFiles(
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
                                              : context
                                                      .watch<ProjectCrtCon>()
                                                      .selectedFiles[index]
                                                      .path
                                                      .split('/')
                                                      .last
                                                      .toLowerCase()
                                                      .contains("pdf")
                                                  ? Stack(
                                                      children: [
                                                        PDFFMPath(
                                                          url: context
                                                              .read<
                                                                  ProjectCrtCon>()
                                                              .selectedFiles[
                                                                  index]
                                                              .path,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            print("object");
                                                            Get.to(() => PDFFMPath(
                                                                url: context
                                                                    .read<
                                                                        ProjectCrtCon>()
                                                                    .selectedFiles[
                                                                        index]
                                                                    .path));
                                                          },
                                                          child: Container(
                                                            width: ScreenSpace
                                                                    .width(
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
                                                            left: ScreenSpace
                                                                    .width(
                                                                        context) *
                                                                0.175,
                                                            top: -5,
                                                            child: Container(
                                                              child: IconButton(
                                                                  onPressed:
                                                                      () {
                                                                    context
                                                                        .read<
                                                                            ProjectCrtCon>()
                                                                        .removeFiles(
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
                                                    )
                                                  //
                                                  : (context
                                                              .watch<
                                                                  ProjectCrtCon>()
                                                              .selectedFiles[
                                                                  index]
                                                              .path
                                                              .split('/')
                                                              .last
                                                              .toLowerCase()
                                                              .contains(
                                                                  "png") ||
                                                          context
                                                              .watch<
                                                                  ProjectCrtCon>()
                                                              .selectedFiles[
                                                                  index]
                                                              .path
                                                              .split('/')
                                                              .last
                                                              .toLowerCase()
                                                              .contains(
                                                                  "jpg") ||
                                                          context
                                                              .watch<
                                                                  ProjectCrtCon>()
                                                              .selectedFiles[
                                                                  index]
                                                              .path
                                                              .split('/')
                                                              .last
                                                              .toLowerCase()
                                                              .contains(
                                                                  "jpeg") ||
                                                          context
                                                              .watch<
                                                                  ProjectCrtCon>()
                                                              .selectedFiles[
                                                                  index]
                                                              .path
                                                              .split('/')
                                                              .last
                                                              .toLowerCase()
                                                              .contains("webp"))
                                                      ? Stack(
                                                          children: [
                                                            InkWell(
                                                                onTap: () {
                                                                  Get.to(() => PhotofilePage(
                                                                      context
                                                                          .read<
                                                                              ProjectCrtCon>()
                                                                          .selectedFiles[index],
                                                                      []));
                                                                },
                                                                child:
                                                                    Image.file(
                                                                  context
                                                                      .read<
                                                                          ProjectCrtCon>()
                                                                      .selectedFiles[index],
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  width: ScreenSpace
                                                                          .width(
                                                                              context) *
                                                                      0.3,
                                                                  height: ScreenSpace
                                                                          .bodyheight(
                                                                              context) *
                                                                      0.15,
                                                                )),
                                                            Positioned(
                                                                left: ScreenSpace
                                                                        .width(
                                                                            context) *
                                                                    0.175,
                                                                top: -5,
                                                                child:
                                                                    Container(
                                                                  child: IconButton(
                                                                      onPressed: () {
                                                                        context
                                                                            .read<ProjectCrtCon>()
                                                                            .removeFiles(index);
                                                                      },
                                                                      icon: Icon(
                                                                        Icons
                                                                            .remove_circle,
                                                                        color: Colors
                                                                            .red[600],
                                                                        size: ScreenSpace.bodyheight(context) *
                                                                            0.05,
                                                                      )),
                                                                )),
                                                          ],
                                                        )
                                                      : Container(
                                                          // child:
                                                          // Image.file( context.read<ProjectCrtCon>().selectedFiles[index],
                                                          //   fit:BoxFit.cover,
                                                          //   width: ScreenSpace.width(context)*0.3 ,
                                                          //   height: ScreenSpace.bodyheight(context)*0.15,)
                                                          ),
                                        );
                                      },
                                    ),
                                  ),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                      widget.selectedMediaProject == null
                          ? Column(
                              children: [
                                CustomBtn(
                                  label: 'Create New Project',
                                  onTap: () {
                                    context.read<ProjectCrtCon>().validateLogin(
                                        UserDetails.periodID,
                                        widget.selectedMediaProject);
                                  },
                                  isclicked:
                                      context.watch<ProjectCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.02),
                              ],
                            )
                          : Column(
                              children: [
                                CustomBtn(
                                  label: 'Update Project',
                                  onTap: () {
                                    context.read<ProjectCrtCon>().validateLogin(
                                        UserDetails.periodID,
                                        widget.selectedMediaProject);
                                    // context.read<ProjectCrtCon>().validateUpdate(
                                    //     UserDetails.periodID,
                                    //     widget.selectedMediaProject!);
                                  },
                                  isclicked:
                                      context.watch<ProjectCrtCon>().isclicked,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Delete project',
                                  onTap: () {
                                    showWarningDialog();
                                  },
                                  isclicked:
                                      context.watch<ProjectCrtCon>().delebtn,
                                ),
                                SizedBox(
                                    height: ScreenSpace.bodyheight(context) *
                                        0.015),
                                CustomBtn(
                                  label: 'Send Notifications',
                                  onTap: () {
                                    context
                                        .read<ProjectCrtCon>()
                                        .SendNotifications(
                                            widget.selectedMediaProject!.id);
                                  },
                                  isclicked: context
                                      .watch<ProjectCrtCon>()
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
                          .read<ProjectCrtCon>()
                          .deleteprojectApi(widget.selectedMediaProject!.id);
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
