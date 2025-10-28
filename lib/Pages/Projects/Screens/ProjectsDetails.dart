// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, sized_box_for_whitespace, avoid_unnecessary_containers

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/ProjectsController.dart';
import 'package:clubapp/Pages/PostingPages/ProjectCreation/Screen/ProjectCreation.dart';
import 'package:clubapp/Pages/Projects/Widgets/DonarDetails.dart';
import 'package:clubapp/Pages/Projects/Widgets/chic_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Controllers/CreationController/ProjectCreation.dart';
import '../../../Widgets/NetworkThumnail.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../../Widgets/URlPDF.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;

class ProjectDetailsPage extends StatelessWidget {
  ProjectDetailsPage({super.key});

// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(
        "Projects",
        theme,
        context,
      ), // () { }
      body: SizedBox(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child: (context.watch<ProjectsCon>().mediaData.isEmpty &&
                (context.watch<ProjectsCon>().cmtapicalled == false &&
                    context.watch<ProjectsCon>().lastcomt == null))
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    // Stack(
                    //     children: [
                    //       _postImagesPager(),
                    //     ],
                    //   ),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),

                    // ?
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                              context
                                  .read<ProjectsCon>()
                                  .selectedProject!
                                  .title,
                              style: theme.textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 16.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                ///${context.read<ProjectsCon>().selectedProject!.createdByName} |
                                " ${context.read<ProjectsCon>().config.alignDateT(context.read<ProjectsCon>().selectedProject!.projectDt)}",
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(color: theme.primaryColor),
                              ),
                              UserDetails.designationId == 2 ||
                                      UserDetails.designationId == 3 ||
                                      UserDetails.designationId == 6 ||
                                      UserDetails.designationId == 4
                                  ? Row(
                                      children: [
                                        SizedBox(width: 15),
                                        InkWell(
                                          onTap: () {
                                            Share.share(context
                                                .read<ProjectsCon>()
                                                .sharetext(context
                                                    .read<ProjectsCon>()
                                                    .selectedProject!));
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(10),
                                            child: Icon(
                                              Icons.share,
                                              color: theme.primaryColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : SizedBox(),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          Text(
                            " ${context.read<ProjectsCon>().selectedProject!.subTitile}",
                            style: theme.textTheme.titleLarge?.copyWith(),
                          ),
                          const SizedBox(height: 10.0),
                          context.read<ProjectsCon>().getrichTextDataDtails(
                                      context
                                          .read<ProjectsCon>()
                                          .selectedProject!
                                          .description) !=
                                  null
                              ? Container(
                                  width: ScreenSpace.width(context),
                                  //height: ScreenSpace.bodyheight(context)*0.15,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: fq.QuillProvider(
                                    configurations: fq.QuillConfigurations(
 controller: context
                                          .read<ProjectsCon>()
                                          .getrichTextDataDtails(context
                                              .read<ProjectsCon>()
                                              .selectedProject!
                                              .description)!,
                                    ),
                                    child: fq.QuillEditor.basic(
                                      // expands: true,
                                    configurations: fq.QuillEditorConfigurations(
 readOnly: true, 
                                    ), 
                                  // true for view only mode
                                    ),
                                  ),
                                )
                              : Text(
                                  "${context.read<ProjectsCon>().selectedProject!.description}",
                                  style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 16.0),
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(6),
                                  topRight: Radius.circular(6),
                                ),
                                border:
                                    Border.all(color: Colors.grey, width: 0.2)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text(
                                    'Project Cost: ',
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                ),
                                Container(
                                  child: Text(
                                    "${context.read<ProjectsCon>().selectedProject!.amount.toStringAsFixed(2)}",
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(6),
                                  topRight: Radius.circular(6),
                                ),
                                border:
                                    Border.all(color: Colors.grey, width: 0.2)),
                            child: Row(
                              children: [
                                Container(
                                  child: Text(
                                    'Beneficiaries: ',
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                ),
                                Container(
                                  child: Text(
                                    "${context.read<ProjectsCon>().selectedProject!.noofBeneficials}",
                                    style: theme.textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16.0),

                          //  Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //    children: [
                          //      Container(
                          //       width: ScreenSpace.width(context)*0.4,
                          //       // color: Colors.red,
                          //       child: Text("Recent comment", style:  theme.textTheme.titleLarge)),
                          //      Row(
                          //        children: [
                          //          StatefulBuilder(
                          //            builder: (context,st) {
                          //              return InkWell(
                          //                child: Container(
                          //                 child: IconButton(onPressed: (){
                          //                   st((){
                          //                      context.read<ProjectsCon>().liked();
                          //                   });
                          //                 }, icon: Icon(//context.read<ProjectsCon>().
                          //                 context.read<ProjectsCon>().selectedProject!.likedbymember == 0?
                          //                  //isLiked==false??
                          //                   Icons.thumb_up_off_alt_outlined:
                          //                   Icons.thumb_up
                          //                   ,
                          //                 color: theme.primaryColor,
                          //                 ))
                          //                ),
                          //              );
                          //            }
                          //          ),
                          //       SizedBox(width: ScreenSpace.width(context)*0.03,),
                          //          Container(
                          //           child: Text(
                          //             context.read<ProjectsCon>().selectedProject!.likecount.toString(),
                          //           style: theme.textTheme.titleLarge,
                          //           )
                          //          ),
                          //        ],
                          //      )
                          //    ],
                          //  ),
                          //   const SizedBox(height: 16.0),
                          //   CommentTile(cmt:
                          //   context.read<ProjectsCon>().lastcomt!= null?
                          //   context.read<ProjectsCon>().lastcomt!
                          //   :null
                          //   ,),
                          //   const SizedBox(height: 16.0),
                          //   ChicButton(
                          //     icon: Icons.comment,
                          //     caption: "Show Comments",
                          //     callback: () {
                          //       Get.toNamed(RoutesName.comments)!.then((value) {
                          //         context.read<ProjectsCon>().refreshProjectDetailsPage();
                          //       });
                          //     },
                          //   ),
                          //   const SizedBox(height: 16.0),
                          //   Text("Content", style:  theme.textTheme.bodyMedium),
                          SizedBox(
                            width: ScreenSpace.width(context),
                            height: ScreenSpace.bodyheight(context) * 0.15,
                            child: ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  context.watch<ProjectsCon>().mediaData.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          ScreenSpace.width(context) * 0.02),
                                  width: ScreenSpace.width(context) * 0.3,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: context
                                                      .read<ProjectsCon>()
                                                      .mediaData[index]
                                                      .isSelected ==
                                                  1
                                              ? Colors.red
                                              : Colors.white),
                                      color: Colors.white),
                                  child: context
                                              .read<ProjectsCon>()
                                              .mediaData[index]
                                              .mediaType ==
                                          2
                                      ? InkWell(
                                          onTap: () {
                                            // for(int i=0;i< context.read<ProjectsCon>().mediaData){

                                            // }
                                            context
                                                .read<ProjectsCon>()
                                                .gotoMedia(context
                                                    .read<ProjectsCon>()
                                                    .mediaData);
                                            // context.read<ProjectsCon>().gotoViewPage(context.read<ProjectsCon>().mediaData[index],context.read<ProjectsCon>().mediaData);

                                            //  context.read<ProjectsCon>().selectMedia(index);
                                            //  Get.to(()=>VideoPlayerPage(filePath: context.read<ProjectsCon>().mediaData[index].mediaUrl,));
                                          },
                                          child: ThumnailPageNetwork(
                                            url:
                                                // "https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8"
                                                context
                                                    .read<ProjectsCon>()
                                                    .mediaData[index]
                                                    .mediaUrl!,
                                          ))
                                      : context
                                                  .read<ProjectsCon>()
                                                  .mediaData[index]
                                                  .mediaType ==
                                              1
                                          ? Stack(
                                              children: [
                                                PDFViewerFromUrl(
                                                  url: context
                                                      .read<ProjectsCon>()
                                                      .mediaData[index]
                                                      .mediaUrl!,
                                                  appbarreq: false,
                                                  title: 'Project',
                                                ),
                                                // NetworkPDF(url:context.read<ProjectsCon>().mediaData[index].mediaUrl),
                                                InkWell(
                                                  onTap: () {
//context.read<ProjectsCon>().gotoMedia(  context.read<ProjectsCon>().mediaData);

                                                    context
                                                        .read<ProjectsCon>()
                                                        .gotoViewPage(
                                                            context
                                                                    .read<
                                                                        ProjectsCon>()
                                                                    .mediaData[
                                                                index],
                                                            context
                                                                .read<
                                                                    ProjectsCon>()
                                                                .mediaData);

                                                    //  context.read<ProjectsCon>().selectMedia(index);
                                                    // print("object");
                                                    // Get.to(()=>FullViewPDFNetwork(title: 'PDF Viwer',
                                                    // url: context.read<ProjectsCon>().mediaData[index].mediaUrl,));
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
                                                )
                                              ],
                                            )
                                          : InkWell(
                                              onTap: () {
                                                context
                                                    .read<ProjectsCon>()
                                                    .gotoMedia(context
                                                        .read<ProjectsCon>()
                                                        .mediaData);

                                                //  context.read<ProjectsCon>().gotoViewPage(context.read<ProjectsCon>().mediaData[index],context.read<ProjectsCon>().mediaData);
                                                //  Get.to(()=>PhotofilePageNetwork(url: context.read<ProjectsCon>().mediaData[index].mediaUrl,
                                                // ));
                                              },
                                              child: Image.network(
                                                context
                                                    .read<ProjectsCon>()
                                                    .mediaData[index]
                                                    .mediaUrl!,
                                                fit: BoxFit.cover,
                                                width:
                                                    ScreenSpace.width(context) *
                                                        0.3,
                                                height: ScreenSpace.bodyheight(
                                                        context) *
                                                    0.15,
                                              )),
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.02,
                          ),
                          context.watch<ProjectsCon>().donarData.isNotEmpty
                              ? ChicButton(
                                  icon: Icons.account_circle_rounded,
                                  caption: "Show donars",
                                  callback: () {
                                    Get.to(ProjectDonarDetails(
                                      title: 'Donar Details',
                                    ));
                                  },
                                )
                              : Container(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
      floatingActionButton: UserDetails.designationId != 2 &&
              UserDetails.designationId != 3 &&
              UserDetails.designationId != 6 &&
              UserDetails.designationId != 4
          ? null
          : FloatingActionButton(
              onPressed: () {
                Get.to(() => Projectcreations(
                          titles: "Project Edit",
                          media: context.watch<ProjectsCon>().mediaData,
                          selectedMediaProject:
                              context.read<ProjectsCon>().selectedProject!,
                        ))!
                    .then((value) {
                  context.read<ProjectCrtCon>().refreshafterUpdate();
                });
              },
              child: Icon(Icons.edit),
            ),
    );
  }

  // ClipRRect _postImagesPager() {
  //   return ClipRRect(
  //     borderRadius: const BorderRadius.only(
  //       bottomLeft: Radius.circular(20.0),
  //       bottomRight: Radius.circular(20.0),
  //     ),
  //     child: AspectRatio(
  //       aspectRatio: 1.0,
  //       child: PageView.builder(
  //         pageSnapping: true,
  //         itemCount: 1,
  //         itemBuilder: (context, index) {
  //           return GestureDetector(
  //             onTap: () {
  //               // cubit.photoBrowser(context, state.postImages[index]);
  //             },
  //             child: (
  //                     //context.watch<ProjectsCon>(). mediaData.isNotEmpty &&
  //                     context
  //                             .watch<ProjectsCon>()
  //                             .selectedMediaProject!
  //                             .mediaType ==
  //                         1)
  //                 ? PDFViewerFromUrl(
  //                     url: context
  //                         .read<ProjectsCon>()
  //                         .selectedMediaProject!
  //                         .mediaUrl!,
  //                     appbarreq: false,
  //                     title: 'Project',
  //                   )
  //                 : (
  //                         //context.watch<ProjectsCon>(). mediaData.isNotEmpty &&
  //                         context
  //                                 .watch<ProjectsCon>()
  //                                 .selectedMediaProject!
  //                                 .mediaType ==
  //                             2)
  //                     ? ThumnailPageNetwork(
  //                         url: context
  //                             .read<ProjectsCon>()
  //                             .selectedMediaProject!
  //                             .mediaUrl!)
  //                     : Image.network(
  //                         context
  //                             .read<ProjectsCon>()
  //                             .selectedMediaProject!
  //                             .mediaUrl!,
  //                         fit: BoxFit.cover,
  //                       ),
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }

  showBottomSheetViewers() {}
}
