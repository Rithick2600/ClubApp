// // ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace, must_be_immutable

// import 'package:clubapp/Constant/ScreenSpace.dart';
// import 'package:clubapp/Constant/padings.dart';
// import 'package:clubapp/Widgets/CustomBtn.dart';
// import 'package:clubapp/Widgets/VideoPlayer.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import '../../../../Constant/UserDetails.dart';
// import '../../../../Controllers/CreationController/ProjectCreation.dart';
// import '../../../../Models/ServiceModels/ProjectModel/GetProjectMediaModel.dart';
// import '../../../../Models/ServiceModels/ProjectModel/GetProjectModel.dart';
// import '../../../../Widgets/NewAppBar.dart';
// import '../../../../Widgets/PathPDF.dart';
// import '../../../../Widgets/Photo_FilePage.dart';
// import '../../../../Widgets/ThumnailPage.dart';
// import 'package:flutter_quill/flutter_quill.dart' as fq;

// class ProjectEditPage extends StatefulWidget {
//   ProjectEditPage(
//       {super.key,
//       required this.titles,
//       required this.media,
//       required this.selectedMediaProject});
//   final String titles;
//   ProjectByPidm selectedMediaProject;
//   List<ProjectMediaMap> media;
//   @override
//   State<ProjectEditPage> createState() => _BookcreationsState();
// }

// class _BookcreationsState extends State<ProjectEditPage> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//       context.read<ProjectCrtCon>().resetAll();
//       context.read<ProjectCrtCon>().mapValues(widget.selectedMediaProject, widget.media);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//         backgroundColor: Colors.grey[200],
//         appBar: appbarNew(
//           widget.titles,
//           theme,
//           context,
//         ),
//         body: Container(
//             width: ScreenSpace.width(context),
//             height: ScreenSpace.bodyheight(context),
//             padding: Paddings.padding3(context),
//             child: SingleChildScrollView(
//               child: Form(
//                 key: context.read<ProjectCrtCon>().formkey,
//                 child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       SingleChildScrollView(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               padding: EdgeInsets.all(10),
//                               child: TextFormField(
//                                 controller:
//                                     context.read<ProjectCrtCon>().mycontroller[0],
//                                 decoration: InputDecoration(
//                                     focusedBorder: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     enabledBorder: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     border: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     labelText: 'Title',
//                                     labelStyle: theme.textTheme.bodyMedium
//                                         ?.copyWith(color: theme.primaryColor)),
//                                 validator: (value) {
//                                   if (value!.isEmpty) {
//                                     return "*Required";
//                                   }
//                                   return null;
//                                 },
//                               ),
//                             ),
//                             SizedBox(
//                                 height: ScreenSpace.bodyheight(context) * 0.01),
            
//                             fq.QuillToolbar.basic(
//                                 iconTheme: fq.QuillIconTheme(
//                                     iconUnselectedColor: Colors.black),
//                                 color: Colors.white,
//                                 sectionDividerColor: Colors.red,
//                                 multiRowsDisplay: false,
//                                 controller:
//                                     context.read<ProjectCrtCon>().controller),
//                         //     SizedBox(height: ScreenSpace.bodyheight(context) * 0.015),
//                         // Container(
//                         //   padding: EdgeInsets.symmetric(horizontal: 
//                         //   ScreenSpace.width(context)*0.02
//                         //   ),
//                         //   child: Text("Subtile",
//                         //   style: theme.textTheme.bodySmall?.copyWith(
//                         //     color: theme.primaryColor
//                         //   ),
//                         //   textAlign: TextAlign.left,
//                         //   ),
//                         // ),
//                         SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
//                             Container(
//                               width: ScreenSpace.width(context),
//                               height: ScreenSpace.bodyheight(context) * 0.15,
//                               margin: EdgeInsets.all(10),
//                               // padding: EdgeInsets.symmetric(horizontal: 20),
//                               decoration: BoxDecoration(
//                                   border: Border(
//                                       bottom:
//                                           BorderSide(color: theme.primaryColor))),
//                                child: fq.QuillEditor(
//                         scrollable: true,
//                         scrollController: ScrollController(),
//                         focusNode: context.read<ProjectCrtCon>().editorFocusNode,
//                         padding: EdgeInsets.all(5),
//                         autoFocus: false,
//                         expands: false,
//                         placeholder: "Subtile",
//                         controller: context.read<ProjectCrtCon>().controller,
//                         readOnly: false, // true for view only mode
//                       ),
//                             ),
//                             Container(
//                               padding: EdgeInsets.all(10),
//                               child: TextFormField(
//                                 onTap: () async {
//                                   context
//                                       .read<ProjectCrtCon>()
//                                       .showDate(context, 2);
//                                 },
//                                 controller:
//                                     context.read<ProjectCrtCon>().mycontroller[2],
//                                 readOnly: true,
//                                 decoration: InputDecoration(
//                                     focusedBorder: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     enabledBorder: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     border: UnderlineInputBorder(
//                                         borderSide: BorderSide(
//                                             color: theme.primaryColor)),
//                                     labelText: 'Project date',
//                                     labelStyle: theme.textTheme.bodyMedium
//                                         ?.copyWith(color: theme.primaryColor),
//                                     suffixIcon: Icon(
//                                       Icons.calendar_month_outlined,
//                                       color: theme.primaryColor,
//                                     )),
//                                 validator: (value) {
//                                   if (value!.isEmpty) {
//                                     return "*Required";
//                                   }
//                                   return null;
//                                 },
//                               ),
//                             ),
            
//                             SizedBox(
//                                 height: ScreenSpace.bodyheight(context) * 0.01),
//                             //  context.read<ProjectCrtCon>().image== null?
//                             InkWell(
//                               onTap: () {
//                                 context.read<ProjectCrtCon>().files.clear();
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.all(10),
//                                 child: TextFormField(
//                                   onTap: () async {
//                                    // context.read<ProjectCrtCon>().getFiels();
//                                   },
//                                   controller: context
//                                       .read<ProjectCrtCon>()
//                                       .mycontroller[3],
//                                   readOnly: true,
//                                   style: theme.textTheme.bodySmall
//                                       ?.copyWith(color: Colors.white),
//                                   decoration: InputDecoration(
//                                       focusedBorder: UnderlineInputBorder(
//                                           borderSide: BorderSide(
//                                               color: theme.primaryColor)),
//                                       enabledBorder: UnderlineInputBorder(
//                                           borderSide: BorderSide(
//                                               color: theme.primaryColor)),
//                                       border: UnderlineInputBorder(
//                                           borderSide: BorderSide(
//                                               color: theme.primaryColor)),
//                                       labelText: 'Attachemnets',
//                                       labelStyle: theme.textTheme.bodyMedium
//                                           ?.copyWith(color: theme.primaryColor),
//                                       suffixIcon: Icon(
//                                         Icons.photo_camera_back,
//                                         color: theme.primaryColor,
//                                       )),
//                                   validator: (value) {
//                                     if (value!.isEmpty) {
//                                       return "*Required";
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               height: 10,
//                             ),
//                             // :
//                             context.read<ProjectCrtCon>().files.isEmpty
//                                 ? Container()
//                                 : Container(
//                                     // color: Colors.red,
//                                     width: ScreenSpace.width(context),
//                                     height:
//                                         ScreenSpace.bodyheight(context) * 0.15,
//                                     child: ListView.builder(
//                                       shrinkWrap: true,
//                                       scrollDirection: Axis.horizontal,
//                                       itemCount: context
//                                           .watch<ProjectCrtCon>()
//                                           .files
//                                           .length,
//                                       itemBuilder:
//                                           (BuildContext context, int index) {
//                                         return Container(
//                                           margin: EdgeInsets.symmetric(
//                                               horizontal:
//                                                   ScreenSpace.width(context) *
//                                                       0.02),
//                                           width: ScreenSpace.width(context) * 0.3,
//                                           decoration: BoxDecoration(
//                                               border:
//                                                   Border.all(color: Colors.red),
//                                               color: Colors.white),
//                                           child: context
//                                                   .read<ProjectCrtCon>()
//                                                   .files[index]
//                                                   .path
//                                                   .split('/')
//                                                   .last.toLowerCase()
//                                                   .contains("mp4")
//                                               ? Stack(
//                                                 children: [
//                                                   InkWell(
//                                                       onTap: () {
//                                                         Get.to(() => VideoPlayerPage(
//                                                               filePath: context
//                                                                   .read<
//                                                                       ProjectCrtCon>()
//                                                                   .files[index]
//                                                                   .path,
//                                                             ));
//                                                       },
//                                                       onLongPress: () {
//                                                         context
//                                                             .read<ProjectCrtCon>()
//                                                             .deleMedia(index);
//                                                       },
//                                                       child: ThumnailPage(
//                                                         filePath: context
//                                                             .read<ProjectCrtCon>()
//                                                             .files[index]
//                                                             .path,
//                                                       )),
            
//                                                 Positioned(
//                                 left: ScreenSpace.width(context)*0.175,
//                                 top: -5,
//                                 child:Container(
//                                   child: IconButton(onPressed: (){
//                                     context.read<ProjectCrtCon>().removeFiles(index);
//                                   }, icon: Icon(
//                                   Icons.remove_circle,
//                                   color: Colors.red[600],
//                                   size: ScreenSpace.bodyheight(context)*0.05,
//                                   )),
//                                 ) ),        
//                                                 ],
//                                               )
//                                               : context
//                                                       .read<ProjectCrtCon>()
//                                                       .files[index]
//                                                       .path
//                                                       .split('/')
//                                                       .last.toLowerCase()
//                                                       .contains("pdf")
//                                                   ? Stack(
//                                                       children: [
//                                                         PDFFMPath(
//                                                             url: context
//                                                                 .read<
//                                                                     ProjectCrtCon>()
//                                                                 .files[index]
//                                                                 .path),
//                                                         // PDFScreen(
//                                                         //   path: context
//                                                         //       .read<
//                                                         //           ProjectCrtCon>()
//                                                         //       .files[index]
//                                                         //       .path,
//                                                         // ),
//                                                         InkWell(
//                                                           onTap: () {
//                                                             print("object");
//                                                             Get.to(
//                                                                 () => PDFFMPath(
//                                                                       url: context
//                                                                           .read<
//                                                                               ProjectCrtCon>()
//                                                                           .files[
//                                                                               index]
//                                                                           .path,
//                                                                     ));
//                                                           },
//                                                           onLongPress: () {
//                                                             context
//                                                                 .read<
//                                                                     ProjectCrtCon>()
//                                                                 .deleMedia(index);
//                                                           },
//                                                           child: Container(
//                                                             width:
//                                                                 ScreenSpace.width(
//                                                                         context) *
//                                                                     0.3,
//                                                             height: ScreenSpace
//                                                                     .bodyheight(
//                                                                         context) *
//                                                                 0.15,
//                                                             // color: Colors.red,
//                                                           ),
//                                                         ),
            
//                                                         Positioned(
//                                                             left:
//                                                                 ScreenSpace.width(
//                                                                         context) *
//                                                                     0.175,
//                                                             top: -5,
//                                                             child: Container(
//                                                               child: IconButton(
//                                                                   onPressed: () {
//                                                                     context
//                                                                         .read<
//                                                                             ProjectCrtCon>()
//                                                                         .removeFiles(
//                                                                             index);
//                                                                   },
//                                                                   icon: Icon(
//                                                                     Icons
//                                                                         .remove_circle,
//                                                                     color: Colors
//                                                                         .red[600],
//                                                                     size: ScreenSpace
//                                                                             .bodyheight(
//                                                                                 context) *
//                                                                         0.05,
//                                                                   )),
//                                                             )),
//                                                       ],
//                                                     )
//                                                   //
//                                                   : (context
//                                                               .read<
//                                                                   ProjectCrtCon>()
//                                                               .files[index]
//                                                               .path
//                                                               .split('/')
//                                                               .last.toLowerCase()
//                                                               .contains("png") ||
//                                                           context
//                                                               .read<
//                                                                   ProjectCrtCon>()
//                                                               .files[index]
//                                                               .path
//                                                               .split('/')
//                                                               .last
//                                                               .contains("jpg") ||
//                                                           context
//                                                               .read<
//                                                                   ProjectCrtCon>()
//                                                               .files[index]
//                                                               .path
//                                                               .split('/')
//                                                               .last.toLowerCase()
//                                                               .contains("jpeg") ||
//                                                           context
//                                                               .read<
//                                                                   ProjectCrtCon>()
//                                                               .files[index]
//                                                               .path
//                                                               .split('/')
//                                                               .last.toLowerCase()
//                                                               .contains("webp"))
//                                                       ? Stack(
//                                                         children: [
//                                                           InkWell(
//                                                               onTap: () {
//                                                                 Get.to(() => PhotofilePage(
//                                                                     context
//                                                                         .read<
//                                                                             ProjectCrtCon>()
//                                                                         .files[index],
//                                                                     []));
//                                                               },
//                                                               onLongPress: () {
//                                                                 context
//                                                                     .read<
//                                                                         ProjectCrtCon>()
//                                                                     .deleMedia(index);
//                                                               },
//                                                               child: Image.file(
//                                                                 context
//                                                                     .read<
//                                                                         ProjectCrtCon>()
//                                                                     .files[index],
//                                                                 fit: BoxFit.cover,
//                                                                 width:
//                                                                     ScreenSpace.width(
//                                                                             context) *
//                                                                         0.3,
//                                                                 height: ScreenSpace
//                                                                         .bodyheight(
//                                                                             context) *
//                                                                     0.15,
//                                                               )),
//                                                            Positioned(
//                                 left: ScreenSpace.width(context)*0.175,
//                                 top: -5,
//                                 child:Container(
//                                   child: IconButton(onPressed: (){
//                                     context.read<ProjectCrtCon>().removeFiles(index);
//                                   }, icon: Icon(
//                                   Icons.remove_circle,
//                                   color: Colors.red[600],
//                                   size: ScreenSpace.bodyheight(context)*0.05,
//                                   )),
//                                 ) ),     
//                                                         ],
//                                                       )
//                                                       : Container(),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                             SizedBox(
//                               height: 10,
//                             ),
//                           ],
//                         ),
//                       ),
                   
//                     ]),
//               ),
//             )));
//   }
// }
