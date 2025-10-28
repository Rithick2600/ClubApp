// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings, sort_child_properties_last

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/dynamic_link_helper.dart';
import 'package:clubapp/Controllers/ProjectsController.dart';
import 'package:clubapp/Models/ServiceModels/FundModel/FundModel.dart';
import 'package:clubapp/Pages/PostingPages/FundCreation/Screen/FundCreation.dart';
import 'package:clubapp/Pages/PostingPages/ProjectCreation/Screen/ProjectCreation.dart';
import 'package:clubapp/Widgets/NetworkThumnail.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Constant/RoutesNames.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Controllers/CreationController/FundRaiscon.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../FunRaising/Widgets/AmountDialog.dart';
import '../../Projects/Widgets/chic_button.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;
import 'DonarDetails.dart';

class NewFundDetailsPage extends StatelessWidget {
  NewFundDetailsPage({super.key, required this.titles, required this.isActive});

  final String titles;
  final int isActive;
// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(
        titles,
        theme,
        context,
      ), // () { }
      body: SizedBox(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child: context.watch<FunRsPCont>().lastCmdApi == false ||
                context.watch<FunRsPCont>().selectedFunP == null
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.03,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Stack(
                        children: [
                          Container(
                            width: ScreenSpace.width(context),
                            height: ScreenSpace.bodyheight(context) * 0.3,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(100)),
                              color: Colors.grey[200],
                            ),
                            child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                child: context
                                            .read<FunRsPCont>()
                                            .selectedFunP!
                                            .media_Url
                                            .contains('null') ||
                                        context
                                            .read<FunRsPCont>()
                                            .selectedFunP!
                                            .media_Url
                                            .contains('mp4') ||
                                        context
                                            .read<FunRsPCont>()
                                            .selectedFunP!
                                            .media_Url
                                            .contains("pdf")
                                    ? Image.asset(
                                        "assets/donate.jpg",
                                        fit: BoxFit.cover,
                                      )
                                    : Image.network(
                                        context
                                            .read<FunRsPCont>()
                                            .selectedFunP!
                                            .media_Url,
                                        fit: BoxFit.cover,
                                      )),
                          ),
                          Positioned(
                              top: 20,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    color: Colors.red[50],
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(6),
                                      topRight: Radius.circular(6),
                                    ),
                                    border: Border.all(
                                        color: Colors.red, width: 0.2)),
                                child: Text(
                                  'Tax Benefits available',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold),
                                ),
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            width: ScreenSpace.width(context),
                            child: LinearPercentIndicator(
                              padding: EdgeInsets.zero,
                              percent: context
                                      .read<FunRsPCont>()
                                      .selectedFunP!
                                      .percent /
                                  100,
                              lineHeight: 6,
                              backgroundColor: Colors.red[50],
                              progressColor: Colors.red[900],
                            ),
                          ),
                          SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.015,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${context.read<FunRsPCont>().selectedFunP!.percent}' // post.percentage!.toStringAsFixed(0)
                                          +
                                          "% Donated",
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    Text(" - "),
                                    Text(
                                      '${context.read<FunRsPCont>().selectedFunP!.paidAmt.toStringAsFixed(2)}', //  post.totalDonate!.toStringAsFixed(0),
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    Text(" / "),
                                    Text(
                                      '${context.read<FunRsPCont>().selectedFunP!.projectValue.toStringAsFixed(2)}', //  post.totalDonate!.toStringAsFixed(0),
                                      style: theme.textTheme.titleSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.01,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                    context
                                        .read<FunRsPCont>()
                                        .selectedFunP!
                                        .title,
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(
                                            fontWeight: FontWeight.w800)),
                                const SizedBox(height: 16.0),
                                Container(
                                  width: ScreenSpace.width(context),
                                  height:
                                      ScreenSpace.bodyheight(context) * 0.06,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // showDialog(context);
                                      context.read<FunRsPCont>().resetdialog();
                                      showDialog<dynamic>(
                                          context: context,
                                          builder: (_) {
                                            return AmountDialog(
                                              id: context
                                                  .read<FunRsPCont>()
                                                  .selectedFunP!
                                                  .id,
                                              titlel: context
                                                  .read<FunRsPCont>()
                                                  .selectedFunP!
                                                  .title,
                                            );
                                          }).then((value) {
                                        if (context
                                                .read<FunRsPCont>()
                                                .isPaidSuccess ==
                                            true) {
                                          Get.offAllNamed(RoutesName.dashboard);
                                        }
                                      });
                                    },
                                    child: Text(
                                      'Donate Now',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16.0),
                                // context.read<FunRsPCont>().getrichTextDataDtails(
                                //             context
                                //                 .read<FunRsPCont>()
                                //                 .selectedFunP!
                                //                 .description) !=
                                //         null
                                //     ?
                                Visibility(
                                  visible:
                                      context.read<FunRsPCont>().textExpaned,
                                  child: Container(
                                    width: ScreenSpace.width(context),
                                    //height: ScreenSpace.bodyheight(context)*0.15,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        context
                                                    .read<FunRsPCont>()
                                                    .getrichTextDataDtails(
                                                        context
                                                            .read<FunRsPCont>()
                                                            .selectedFunP!
                                                            .description) ==
                                                null
                                            ? SizedBox()
                                            : fq.QuillProvider(
                                              configurations: fq.QuillConfigurations(
                                                 controller: context
                                                    .read<FunRsPCont>()
                                                    .getrichTextDataDtails(
                                                        context
                                                            .read<FunRsPCont>()
                                                            .selectedFunP!
                                                            .description)!,
                                              ),
                                              child: fq.QuillEditor.basic(
                                                 configurations: fq.QuillEditorConfigurations(
  readOnly:
                                                      true,
                                                 ),
                                                 // true for view only mode
                                                ),
                                            ),
                                        SizedBox(
                                          height:
                                              ScreenSpace.bodyheight(context) *
                                                  0.01,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            context
                                                .read<FunRsPCont>()
                                                .showmore();
                                          },
                                          child: Text(
                                            "Show less",
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                                    color: theme.primaryColor),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible:
                                      !context.read<FunRsPCont>().textExpaned,
                                  child: ExpandableText(
                                    context
                                        .read<FunRsPCont>()
                                        .getrichTextDataDtails(context
                                            .read<FunRsPCont>()
                                            .selectedFunP!
                                            .description)!
                                        .document
                                        .toPlainText(),
                                    expandText: 'show more',
                                    collapseText: 'show less',
                                    maxLines: 5,
                                    linkColor: Colors.blue,
                                    onLinkTap: () {
                                      context.read<FunRsPCont>().showmore();
                                    },
                                  ),
                                ),
                                //New changes
                                //                      Text("Project Details", style:  theme.textTheme.titleLarge),
                                //                      const SizedBox(height: 16.0),
                                //                       Container(
                                //   // margin: EdgeInsets.all(margin),
                                //   padding: const EdgeInsets.all(10.0),
                                //   decoration: BoxDecoration(
                                //     borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                                //     color: theme.cardColor,
                                //   ),
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.stretch,
                                //     children: [
                                //       Text(

                                //         "Project Date - ${context.read<FunRsPCont>().config.alignDateT(context.read<FunRsPCont>().selectedFunP!.createdOn)}",
                                //         //textAlign: TextAlign.right,
                                //         style: theme.textTheme.bodyMedium?.copyWith(color: theme.primaryColor ),
                                //       ),
                                //        const SizedBox(height: 10.0),
                                //       // Text(
                                //       //   "Last date to register - 22-06-2022",
                                //       //   style: theme.textTheme.bodyMedium?.copyWith(color: theme.primaryColor ),
                                //       // ),
                                //       //  const SizedBox(height: 10.0),
                                //         InkWell(
                                //         onTap: (){

                                //            context.read<FunRsPCont>().config.launchInWebViewadrees(Uri.parse("${context.read<FunRsPCont>().selectedFunP!.}"));
                                //         },
                                //         child: Text(
                                //           "www.google.com",
                                //           style: theme.textTheme.bodyMedium?.copyWith(
                                //             color: Colors.blue,
                                //             decoration: TextDecoration.underline,
                                //           ),
                                //         ),
                                //       ),
                                //       const SizedBox(height: 10.0),
                                //       InkWell(
                                //         onTap: (){
                                //            context.read<FunRsPCont>().config.launchInWebViewadrees( Uri.parse("https://www.google.com/maps/search/?api=1&query=22 West Street Ram nagar Coimbatore 6410009 Tamilnadu"));
                                //         },
                                //         child: SizedBox(
                                //           width: ScreenSpace.width(context),
                                //           child: Text(
                                //             "22 West Street\nRam nagar Coimbatore 6410009\nTamilnadu",
                                //             style: theme.textTheme.bodyMedium,
                                //           ),
                                //         ),
                                //       ),

                                //     ],
                                //   ),
                                // ),
                                //
                                // Text("Recent comment",
                                //     style: theme.textTheme.titleLarge),
                                // const SizedBox(height: 16.0),
                                // CommentTileFP(
                                //   cmt: context.read<FunRsPCont>().lastCmd,
                                // ),

                                //   Text("Content", style:  theme.textTheme.bodyMedium),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Container(
                              //   padding: EdgeInsets.all(5),
                              //   decoration: BoxDecoration(
                              //       color: Colors.grey[50],
                              //       borderRadius: BorderRadius.only(
                              //         bottomRight: Radius.circular(6),
                              //         topRight: Radius.circular(6),
                              //       ),
                              //       border:
                              //           Border.all(color: Colors.grey, width: 0.2)),
                              //   child: Row(
                              //     children: [
                              //       Icon(
                              //         Icons.comment,
                              //         size: 20.0,
                              //         color: theme.colorScheme.primary,
                              //       ),
                              //       const SizedBox(width: 8.0),
                              //       Text(
                              //         post.commentsCnt.toString(),
                              //         style: theme.textTheme.bodySmall,
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              // SizedBox(
                              //   width: ScreenSpace.width(context) * 0.05,
                              // ),
                              Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(6),
                                      topRight: Radius.circular(6),
                                    ),
                                    border: Border.all(
                                        color: Colors.grey, width: 0.2)),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.remove_red_eye,
                                      size: 20.0,
                                      color: theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: 8.0),
                                    Text(
                                      context
                                          .read<FunRsPCont>()
                                          .selectedFunP!
                                          .viewCnt
                                          .toString(),
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              // SizedBox(
                              //   width: ScreenSpace.width(context) * 0.05,
                              // ),

                              // SizedBox(
                              //         width: ScreenSpace.width(context) * 0.05,
                              //       ),
                              Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(6),
                                      topRight: Radius.circular(6),
                                    ),
                                    border: Border.all(
                                        color: Colors.grey, width: 0.2)),
                                child: Text(
                                  //
                                  context.read<FunRsPCont>().config.alignDateT(
                                      context
                                          .read<FunRsPCont>()
                                          .selectedFunP!
                                          .projectDt),
                                  style: theme.textTheme.bodySmall?.copyWith(),
                                ),
                              ),

                              UserDetails.designationId == 2 ||
                                      UserDetails.designationId == 3 ||
                                      UserDetails.designationId == 6 ||
                                      UserDetails.designationId == 4
                                  ? InkWell(
                                      onTap: () {
                                        // Share.share(context
                                        //     .read<FunRsPCont>()
                                        //     .sharetextNon_Member(context
                                        //         .read<FunRsPCont>()
                                        //         .selectedFunP!));
                                        showWarningDialog(
                                            context,
                                            context
                                                .read<FunRsPCont>()
                                                .selectedFunP!);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                            color: Colors.grey[50],
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(6),
                                              topRight: Radius.circular(6),
                                            ),
                                            border: Border.all(
                                                color: Colors.grey,
                                                width: 0.2)),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.file_upload_outlined,
                                              size: 20.0,
                                              color: theme.colorScheme.primary,
                                            ),
                                            const SizedBox(width: 8.0),
                                            Text(
                                              'Share',
                                              style: theme.textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : SizedBox(),
                            ],
                          ),
                          SizedBox(
                              height: ScreenSpace.bodyheight(context) * 0.02),
                          // Wrap(
                          //     spacing: 8.0, // width
                          //     runSpacing: 8.0, // height
                          //     children: listContainersProduct(theme, context)),
                          // SizedBox(
                          //   height: ScreenSpace.bodyheight(context) * 0.02,
                          // ),
                          // context.watch<FunRsPCont>().filterdonarsList.length>3?
                          ChicButton(
                            icon: Icons.account_circle_rounded,
                            caption: "Show donars",
                            callback: () {
                              Get.to(DonarDetails(
                                title: 'Donar Details',
                              ));
                            },
                          ), //:Container(),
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
                          //                      context.read<FunRsPCont>().liked();
                          //                   });
                          //                 }, icon: Icon(//context.read<FunRsPCont>().
                          //                 context.read<FunRsPCont>().selectedProject!.likedbymember == 0?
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
                          //             context.read<FunRsPCont>().selectedProject!.likecount.toString(),
                          //           style: theme.textTheme.titleLarge,
                          //           )
                          //          ),
                          //        ],
                          //      )
                          //    ],
                          //  ),
                          //   const SizedBox(height: 16.0),
                          //   CommentTile(cmt:
                          //   context.read<FunRsPCont>().lastcomt!= null?
                          //   context.read<FunRsPCont>().lastcomt!
                          //   :null
                          //   ,),
                          //   const SizedBox(height: 16.0),
                          //   ChicButton(
                          //     icon: Icons.comment,
                          //     caption: "Show Comments",
                          //     callback: () {
                          //       Get.toNamed(RoutesName.comments)!.then((value) {
                          //         context.read<FunRsPCont>().refreshProjectDetailsPage();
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
                                  context.watch<FunRsPCont>().mediaData.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          ScreenSpace.width(context) * 0.02),
                                  width: ScreenSpace.width(context) * 0.3,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: context
                                                      .read<FunRsPCont>()
                                                      .mediaData[index]
                                                      .isSelected ==
                                                  1
                                              ? Colors.red
                                              : Colors.white),
                                      color: Colors.white),
                                  child: context
                                              .read<FunRsPCont>()
                                              .mediaData[index]
                                              .mediaType ==
                                          2
                                      ? InkWell(
                                          onTap: () {
                                            // for(int i=0;i< context.read<FunRsPCont>().mediaData){

                                            // }
                                            context
                                                .read<FunRsPCont>()
                                                .gotoMedia(context
                                                    .read<FunRsPCont>()
                                                    .mediaData);
                                            // context.read<FunRsPCont>().gotoViewPage(context.read<FunRsPCont>().mediaData[index],context.read<FunRsPCont>().mediaData);

                                            //  context.read<FunRsPCont>().selectMedia(index);
                                            //  Get.to(()=>VideoPlayerPage(filePath: context.read<FunRsPCont>().mediaData[index].mediaUrl,));
                                          },
                                          child: ThumnailPageNetwork(
                                            url:
                                                // "https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8"
                                                context
                                                    .read<FunRsPCont>()
                                                    .mediaData[index]
                                                    .mediaUrl!,
                                          ))
                                      : context
                                                  .read<FunRsPCont>()
                                                  .mediaData[index]
                                                  .mediaType ==
                                              1
                                          ? Stack(
                                              children: [
                                                PDFViewerFromUrl(
                                                  url: context
                                                      .read<FunRsPCont>()
                                                      .mediaData[index]
                                                      .mediaUrl!,
                                                  appbarreq: false,
                                                  title: 'Project',
                                                ),
                                                // NetworkPDF(url:context.read<FunRsPCont>().mediaData[index].mediaUrl),
                                                InkWell(
                                                  onTap: () {
//context.read<FunRsPCont>().gotoMedia(  context.read<FunRsPCont>().mediaData);

                                                    context
                                                        .read<FunRsPCont>()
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

                                                    //  context.read<FunRsPCont>().selectMedia(index);
                                                    // print("object");
                                                    // Get.to(()=>FullViewPDFNetwork(title: 'PDF Viwer',
                                                    // url: context.read<FunRsPCont>().mediaData[index].mediaUrl,));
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
                                                    .read<FunRsPCont>()
                                                    .gotoMedia(context
                                                        .read<FunRsPCont>()
                                                        .mediaData);

                                                //  context.read<FunRsPCont>().gotoViewPage(context.read<FunRsPCont>().mediaData[index],context.read<FunRsPCont>().mediaData);
                                                //  Get.to(()=>PhotofilePageNetwork(url: context.read<FunRsPCont>().mediaData[index].mediaUrl,
                                                // ));
                                              },
                                              child: Image.network(
                                                context
                                                    .read<FunRsPCont>()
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
                          SizedBox(
                              height: ScreenSpace.bodyheight(context) * 0.02),
                          isActive == 0 && UserDetails.designationId != 5
                              ? ChicButton(
                                  icon: Icons.assignment_add,
                                  caption: "Convert to project",
                                  callback: () async {
                                    Get.to(() => Projectcreations(
                                        titles: "New Project",
                                        fund: context
                                            .read<FunRsPCont>()
                                            .selectedFunP!));
                                    //  context.read<ProjectCrtCon>().funcTOProject(context.read<FunRsPCont>().selectedFunP!);
                                  },
                                )
                              : SizedBox(),
                          SizedBox(
                              height: ScreenSpace.bodyheight(context) * 0.02),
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
                Get.to(() => Fundcreations(
                          titles: "Fund Edit",
                          selectedFunP:
                              context.read<FunRsPCont>().selectedFunP!,
                        ))!
                    .then((value) {
                  context.read<FundRaisCrtCon>().refreshafterUpdate();
                });
              },
              child: Icon(Icons.edit),
            ),
    );
  }

  List<Widget> listContainersProduct(ThemeData theme, BuildContext context) {
    return List.generate(
      context.watch<FunRsPCont>().filterdonarsList.length > 3
          ? 3
          : context.watch<FunRsPCont>().filterdonarsList.length,
      (index) => InkWell(
        onTap: () {},
        child: Container(
          height: ScreenSpace.bodyheight(context) * 0.05,
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.05),
              border: Border.all(color: theme.primaryColor, width: 1),
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  context
                      .watch<FunRsPCont>()
                      .filterdonarsList[index]
                      .donarName
                      .toString(),
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.primaryColor,
                  ))
            ],
          ),
        ),
      ),
    );
  }

  void showWarningDialog(
      BuildContext context,  FundByPidm data) async {
    Get.defaultDialog(
        // contentPadding:EdgeInsets.zero,
        title: '',
        content: Container(
          width: ScreenSpace.width(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () async {
                      DynamicLinkHelper dHelper = DynamicLinkHelper();

                      String? dynamicfundLink =
                          await dHelper.createDYLinkFundTrnsPage('${data.id}');
                      Share.share(context
                          .read<FunRsPCont>()
                          .sharetextMember(data, dynamicfundLink));
                      Get.back();
                    },
                    child: Text('Member')),
              ),
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      Share.share(
                          context.read<FunRsPCont>().sharetextNon_Member(data));
                      Get.back(); // context.read<BookCrtCon>().deletebookApi(widget.data!.id);
                    },
                    child: Text('Non-Member')),
              )
            ],
          ),
        ));
  }

  ClipRRect _postImagesPager() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(20.0),
        bottomRight: Radius.circular(20.0),
      ),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: PageView.builder(
          pageSnapping: true,
          itemCount: 2,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // cubit.photoBrowser(context, state.postImages[index]);
              },
              child: Image.asset(
                "assets/books.webp",
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }
}
