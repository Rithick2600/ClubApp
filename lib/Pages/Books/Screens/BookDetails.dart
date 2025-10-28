// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings, sized_box_for_whitespace

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/BookController.dart';
import 'package:clubapp/Pages/PostingPages/BookCreation/Screen/BookCreation.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../Constant/UserDetails.dart';
import '../../../Controllers/CreationController/BookCreation.dart';
import '../../../Models/ServiceModels/BookModel/BookService.dart';
import '../../../Widgets/NewAppBar.dart';

class BookDetailsPage extends StatelessWidget {
  BookDetailsPage(
      {super.key,
      required this.titles,
      required this.post,
      // required this.pdfDocumentList,
      required this.createdByname});

  final String titles;
  BookByPidm? post;
  String createdByname;

  // List<PDFDocument>? pdfDocumentList;
// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(
        titles,
        theme,
        context,
      ), //() { }
      body: context.watch<Bookcontroller>().mediaData.isEmpty &&
              context.watch<Bookcontroller>().ismediaCalled == false
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Container(
              width: ScreenSpace.width(context),
              height: ScreenSpace.bodyheight(context),
              padding: EdgeInsets.symmetric(
                  horizontal: ScreenSpace.width(context) * 0.01),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(post!.title,
                              //context.read<Bookcontroller>().post!.title,
                              style: theme.textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 16.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                // createdByname.toString() +
                                //     " || " +
                                context
                                    .read<Bookcontroller>()
                                    .config
                                    .alignDateT(post!.createdOn),
                                //"${context.read<Bookcontroller>().post!.authorName} | ${DateTime.now()}",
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
                                                .read<Bookcontroller>()
                                                .sharetext(post!));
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
                          const SizedBox(height: 16.0),

                          // ? pdf viewer
                          // Container(
                          //   width: ScreenSpace.width(context),
                          //   height: ScreenSpace.bodyheight(context)*0.65,
                          //  color: Colors.white,
                          //   child: context.watch<Bookcontroller>().pdfDocument == null
                          //   ? Center(child: Container(
                          //     child: Text('url not loaded..!!'),
                          //   )):
                          //   Stack(
                          //     children: [
                          //       ALLTypePDF(document: context.read<Bookcontroller>().pdfDocument),
                          //       //PDFScreen(path: file!.path,),
                          //       Positioned(
                          //         top:ScreenSpace.bodyheight(context)*0.58,
                          //         left:ScreenSpace.width(context)*0.7,
                          //         child: Container(
                          //           child: ElevatedButton(
                          //             onPressed: (){
                          //        Get.to(()=>
                          //        PDFViewerFromUrl(url: context.read<Bookcontroller>().mediaData[1].mediaUrl)
                          //       // FullViewPDF(document: context.read<Bookcontroller>().pdfDocument, title: 'PDF Viewer')
                          //        );
                          //        //PDFScreen(path:file!.path,isfullview: true,));
                          //           }, child: Text("View",
                          //           style: theme.textTheme.bodySmall?.copyWith(
                          //             color: Colors.white
                          //           ),
                          //           )),
                          //         ),
                          //       )
                          //     ],
                          //   ),
                          // ),
                          // SizedBox(
                          //   height: ScreenSpace.bodyheight(context) * 0.01,
                          // ),
                          // ? content
                          context.read<Bookcontroller>().getrichTextDataDtails(
                                      post!.description) ==
                                  null
                              ? Text(post!.description,
                                  //  "${context.watch<Bookcontroller>().post!.content}",
                                  style: theme.textTheme.bodyMedium)
                              : Container(
                                  width: ScreenSpace.width(context),
                                  //height: ScreenSpace.bodyheight(context)*0.15,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: fq.QuillProvider(
                                    configurations: fq.QuillConfigurations(
                                      controller: context
                                          .read<Bookcontroller>()
                                          .getrichTextDataDtails(
                                              post!.description)!,
                                    ),
                                    child: fq.QuillEditor.basic(
                                        configurations:
                                            QuillEditorConfigurations(
                                      //    controller: context
                                      // .read<Bookcontroller>()
                                      // .getrichTextDataDtails(
                                      //     post!.description)!,
                                      readOnly: true,
                                    )),
                                  ),
                                ),
                          const SizedBox(height: 16.0),
                          // Text("Recent comment", style:  theme.textTheme.titleLarge),
                          // const SizedBox(height: 16.0),
                          //CommentTile(context.watch<Bookcontroller>().cm!),
                          // const SizedBox(height: 16.0),
                          // ChicButton(
                          //   icon: Icons.comment,
                          //   caption: "Show Comments",
                          //   callback: () {
                          //     Get.to(CommentsPageBooks());
                          //   },
                          // ),
                          //  const SizedBox(height: 16.0),
                          //   Text("Content", style:  theme.textTheme.bodyMedium),
                          SizedBox(
                            width: ScreenSpace.width(context),
                            height: ScreenSpace.bodyheight(context) * 0.15,
                            child: ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: context
                                      .watch<Bookcontroller>()
                                      .mediaData
                                      .isEmpty
                                  ? 0
                                  : context
                                      .watch<Bookcontroller>()
                                      .mediaData
                                      .length,
                              itemBuilder: (BuildContext context, int index) {
                                return context
                                        .read<Bookcontroller>()
                                        .mediaData
                                        .isEmpty
                                    ? Container()
                                    : Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal:
                                                ScreenSpace.width(context) *
                                                    0.02),
                                        width: ScreenSpace.width(context) * 0.3,
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: Colors.white),
                                            color: Colors.white),
                                        child: context
                                                    .read<Bookcontroller>()
                                                    .mediaData[index]
                                                    .mediaType ==
                                                1
                                            ? Stack(
                                                children: [
                                                  PDFViewerFromUrl(
                                                    url: context
                                                        .read<Bookcontroller>()
                                                        .mediaData[index]
                                                        .mediaUrl!,
                                                    appbarreq: false,
                                                    title: 'Project',
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      //   context.read<Bookcontroller>().gotoMedia(context.read<Bookcontroller>().mediaData);
                                                      context
                                                          .read<
                                                              Bookcontroller>()
                                                          .gotoViewPage(
                                                              context
                                                                      .read<
                                                                          Bookcontroller>()
                                                                      .mediaData[
                                                                  index],
                                                              context
                                                                  .read<
                                                                      Bookcontroller>()
                                                                  .mediaData);
                                                    },
                                                    child: Container(
                                                      width: ScreenSpace.width(
                                                              context) *
                                                          0.3,
                                                      height: ScreenSpace
                                                              .bodyheight(
                                                                  context) *
                                                          0.15,
                                                    ),
                                                  )
                                                ],
                                              )
                                            : InkWell(
                                                onTap: () {
                                                  context
                                                      .read<Bookcontroller>()
                                                      .gotoMedia(context
                                                          .read<
                                                              Bookcontroller>()
                                                          .mediaData);
                                                  //  context.read<Bookcontroller>().gotoViewPage(context.read<Bookcontroller>().mediaData[index],context.read<Bookcontroller>().mediaData);
                                                },
                                                child: Image.network(
                                                  context
                                                      .read<Bookcontroller>()
                                                      .mediaData[index]
                                                      .mediaUrl!,
                                                  fit: BoxFit.cover,
                                                  width: ScreenSpace.width(
                                                          context) *
                                                      0.3,
                                                  height:
                                                      ScreenSpace.bodyheight(
                                                              context) *
                                                          0.15,
                                                )),
                                      );
                              },
                            ),
                          ),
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
                Get.to(() => Bookcreations(
                          titles: 'Book New Page',
                          data: post!,
                          media: context.read<Bookcontroller>().mediaData,
                        ))!
                    .then((value) {
                  context.read<BookCrtCon>().refreshafterUpdate();
                });
              },
              child: Icon(
                Icons.edit,
              ),
            ),
    );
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
