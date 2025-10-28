// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, unnecessary_null_comparison, prefer_if_null_operators

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Pages/PostingPages/EventCreation/Screen/EventCreation.dart';
// import 'package:clubapp/Controllers/Projects.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Controllers/CreationController/EventCreatcont.dart';
import '../../../Controllers/EventsController.dart';
import '../../../Widgets/NetworkThumnail.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../../Widgets/URlPDF.dart';
import 'package:flutter_quill/flutter_quill.dart' as fq;

class EventsDetailsPage extends StatefulWidget {
  EventsDetailsPage({
    super.key,
    required this.titles,
  });

  final String titles;

  @override
  State<EventsDetailsPage> createState() => _EventsDetailsPageState();
}

class _EventsDetailsPageState extends State<EventsDetailsPage> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(
        widget.titles,
        theme,
        context,
      ), // () { }
      body: SizedBox(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child:
            //context.watch<EventControler>().eventlist.isEmpty ||
            context.read<EventControler>().selectedList == null
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    child: Column(
                    children: [
                      SizedBox(
                        height: ScreenSpace.bodyheight(context) * 0.01,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                                context.read<EventControler>().selectedList ==
                                        null
                                    ? ''
                                    : context
                                        .read<EventControler>()
                                        .selectedList!
                                        .title,
                                style: theme.textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800)),
                            const SizedBox(height: 16.0),
                            Text(
                              //${context.read<EventControler>().selectedList!.createdByName} |
                              "${context.read<EventControler>().config.alignDateT(context.read<EventControler>().selectedList!.createdOn)}",
                              textAlign: TextAlign.right,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(color: theme.primaryColor),
                            ),
                            const SizedBox(height: 16.0),
                            context
                                        .read<EventControler>()
                                        .getrichTextDataDtails(context
                                            .read<EventControler>()
                                            .selectedList!
                                            .description) !=
                                    null
                                ? Container(
                                    width: ScreenSpace.width(context),
                                    //height: ScreenSpace.bodyheight(context)*0.15,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    child: fq.QuillProvider(
                                      configurations: fq.QuillConfigurations(
                                        controller: context
                                            .read<EventControler>()
                                            .getrichTextDataDtails(context
                                                .read<EventControler>()
                                                .selectedList!
                                                .description)!,
                                      ),
                                      child: fq.QuillEditor.basic(
                                        configurations:
                                            fq.QuillEditorConfigurations(
                                          readOnly: true,
                                        ),
                                        // true for view only mode
                                      ),
                                    ),
                                  )
                                : Text(
                                    "${context.watch<EventControler>().selectedList!.description}",
                                    style: theme.textTheme.bodyMedium),
                            const SizedBox(height: 16.0),
                            //New changes
                            //  Text("Event Details", style:  theme.textTheme.titleLarge),
                            //  const SizedBox(height: 16.0),
                            Container(
                              // margin: EdgeInsets.all(margin),
                              padding: const EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(8.0)),
                                  color: theme.cardColor,
                                  boxShadow: [
                                    BoxShadow(blurRadius: 5, color: Colors.grey)
                                  ]),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: ScreenSpace.width(context) *
                                                0.28,
                                            child: Text('Event Start Date'),
                                          ),
                                          Container(
                                            // width: ScreenSpace.width(context) *
                                            //     0.3,
                                            child: Text(' : '),
                                          ),
                                          Container(
                                            width: ScreenSpace.width(context) *
                                                0.4,
                                            child: Row(
                                              children: [
                                                Text(
                                                  "${context.read<EventControler>().config.alignDateT(context.read<EventControler>().selectedList!.eventTs)}",
                                                  //textAlign: TextAlign.right,
                                                  style: theme
                                                      .textTheme.bodyMedium
                                                      ?.copyWith(
                                                          color: theme
                                                              .primaryColor),
                                                ),
                                                SizedBox(
                                                    width: ScreenSpace.width(
                                                            context) *
                                                        0.01),
                                                Text(
                                                  "${context.read<EventControler>().config.getTimeOnly(context.read<EventControler>().selectedList!.eventTs)}",
                                                  //textAlign: TextAlign.right,
                                                  style: theme
                                                      .textTheme.bodyMedium
                                                      ?.copyWith(
                                                          color: theme
                                                              .primaryColor),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      UserDetails.designationId == 2 ||
                                              UserDetails.designationId == 3 ||
                                              UserDetails.designationId == 6 ||
                                              UserDetails.designationId == 4
                                          ? InkWell(
                                              onTap: () {
                                                if (context
                                                    .read<EventControler>()
                                                    .selectedList!
                                                    .eventUrl
                                                    .isEmpty) {
                                                  Share.share(context
                                                      .read<EventControler>()
                                                      .sharetextLink(context
                                                          .read<
                                                              EventControler>()
                                                          .selectedList!));
                                                } else {
                                                  Share.share(context
                                                      .read<EventControler>()
                                                      .sharetext(context
                                                          .read<
                                                              EventControler>()
                                                          .selectedList!));
                                                }
                                              },
                                              child: Container(
                                                padding: EdgeInsets.all(10),
                                                child: Icon(
                                                  Icons.share,
                                                  color: theme.primaryColor,
                                                ),
                                              ),
                                            )
                                          : SizedBox(),
                                    ],
                                  ),
                                  const SizedBox(height: 15.0),

                                  context
                                          .read<EventControler>()
                                          .selectedList!
                                          .eventEndTs
                                          .isEmpty
                                      ? Container()
                                      : Row(
                                          children: [
                                            Container(
                                              width:
                                                  ScreenSpace.width(context) *
                                                      0.28,
                                              child: Text('Event End Date'),
                                            ),
                                            Container(
                                              // width: ScreenSpace.width(context) *
                                              //     0.3,
                                              child: Text(' : '),
                                            ),
                                            Container(
                                              width:
                                                  ScreenSpace.width(context) *
                                                      0.4,
                                              child: Text(
                                                "${context.read<EventControler>().config.alignDateT(context.read<EventControler>().selectedList!.eventEndTs)}  ${context.read<EventControler>().config.getTimeOnly(context.read<EventControler>().selectedList!.eventEndTs)}",
                                                //textAlign: TextAlign.right,
                                                style: theme
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                        color:
                                                            theme.primaryColor),
                                              ),
                                            ),
                                          ],
                                        ),
                                  const SizedBox(height: 20.0),
                                  //  Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //    children: [
                                  //     Container(
                                  //       width: ScreenSpace.width(context)*0.3,
                                  //       child: Text("Event Start Time: "),

                                  //     ),
                                  //      Container(
                                  //        width: ScreenSpace.width(context)*0.52,
                                  //        child: Text(
                                  //         " ${context.read<EventControler>().config.splitTime24HrTo12(context.read<EventControler>().selectedList!.eventTs)}",
                                  //         //textAlign: TextAlign.right,
                                  //         style: theme.textTheme.bodyMedium
                                  //             ?.copyWith(color: theme.primaryColor),
                                  //                                    ),
                                  //      ),
                                  //    ],
                                  //  ),
                                  // const SizedBox(height: 20.0),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width:
                                            ScreenSpace.width(context) * 0.28,
                                        child: Text('Last date to Register'),
                                      ),
                                      Container(
                                        // width: ScreenSpace.width(context) *
                                        //     0.3,
                                        child: Text(': '),
                                      ),
                                      Container(
                                        width:
                                            ScreenSpace.width(context) * 0.52,
                                        child: Text(
                                          "${context.read<EventControler>().config.alignDateT(context.read<EventControler>().selectedList!.lastDtToReg)}",
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  color: theme.primaryColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20.0),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width:
                                            ScreenSpace.width(context) * 0.28,
                                        child: Text('Link'),
                                      ),
                                      Container(
                                        // width: ScreenSpace.width(context) *
                                        //     0.3,
                                        child: Text(': '),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          // context.read<EventControler>().config.launchEmailSubmission();
                                          //  String mail = "https://eazypayuat.icicibank.com/EazyPG?merchantid=600453&mandatory%20fields=TA4Wket1zXwfiW12psHf3Q==&optional%20fields=&returnurl=qTpwXa1kaLezUmDVSvOvsYxWAeOIQ/TKHR96Nn3c9FtAsG1HiDrGBikaDZMES3iD&Reference%20No=qKB5mxlPfQlYGQGfVqBDyw==&submerchantid=KaQgYFMI/2KddWbxRkVk/Q==&transaction%20amount=HmhZObeWCEmhTRnGvkhVIA==&paymode=rbtLcyyR96aJdg0XVa4JwQ==";
                                          context
                                              .read<EventControler>()
                                              .config
                                              .launchInWebViewadrees(Uri.parse(
                                                  //mail
                                                  "${context.read<EventControler>().selectedList!.eventUrl}"));
                                        },
                                        child: Container(
                                          width:
                                              ScreenSpace.width(context) * 0.52,
                                          child: Text(
                                            " ${context.read<EventControler>().selectedList!.eventUrl}",
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: Colors.blue,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20.0),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width:
                                            ScreenSpace.width(context) * 0.28,
                                        child: Text('Venue'),
                                      ),
                                      Container(
                                        // width: ScreenSpace.width(context) *
                                        //     0.3,
                                        child: Text(': '),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          // context
                                          //     .read<EventControler>()
                                          //     .config
                                          //     .launchInWebViewadrees(Uri.parse(
                                          //         "https://www.google.com/maps/search/?api=1&query=22 West Street Ram nagar Coimbatore 6410009 Tamilnadu"));
                                        },
                                        child: Container(
                                          width:
                                              ScreenSpace.width(context) * 0.52,
                                          child: Text(
                                            "${context.read<EventControler>().selectedList!.eventVenue}",
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  // ElevatedButton(
                                  //       onPressed:  (){

                                  //        // context.read<EventControler>().launchInWebViewOrVC(11.012308, 76.963207);
                                  //       context.read<EventControler>().launchInWebViewadrees("22 West Street\nRam nagar Coimbatore 6410009\nTamilnadu");
                                  //       },
                                  //       child: const Text('Launch in app'),
                                  //     ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16.0),

                            SizedBox(
                              width: ScreenSpace.width(context),
                              height: ScreenSpace.bodyheight(context) * 0.15,
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: context
                                            .watch<EventControler>()
                                            .selectedList !=
                                        null
                                    ? context
                                        .watch<EventControler>()
                                        .selectedList!
                                        .eventsMediaMaps
                                        .length
                                    : 0,
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal:
                                            ScreenSpace.width(context) * 0.02),
                                    width: ScreenSpace.width(context) * 0.3,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: context
                                                        .read<EventControler>()
                                                        .selectedList!
                                                        .eventsMediaMaps[index]
                                                        .isSelected ==
                                                    1
                                                ? Colors.red
                                                : Colors.white),
                                        color: Colors.white),
                                    child: context
                                                .read<EventControler>()
                                                .selectedList!
                                                .eventsMediaMaps[index]
                                                .mediaType ==
                                            2
                                        ? InkWell(
                                            onTap: () {
                                              //   st((){
                                              context
                                                  .watch<EventControler>()
                                                  .selectMedia2(context
                                                      .read<EventControler>()
                                                      .selectedList!
                                                      .eventsMediaMaps[index]);

                                              // });
                                              //  context.watch<EventControler>().selectMedia(index);
                                              //  Get.to(()=>VideoPlayerPage(filePath: context.read<EventControler>().projectMedialist[index].mediaUrl,));
                                            },
                                            child: ThumnailPageNetwork(
                                              url: context
                                                  .read<EventControler>()
                                                  .selectedList!
                                                  .eventsMediaMaps[index]
                                                  .mediaUrl,
                                            ))
                                        : context
                                                    .watch<EventControler>()
                                                    .selectedList!
                                                    .eventsMediaMaps[index]
                                                    .mediaType ==
                                                1
                                            ? Stack(
                                                children: [
                                                  PDFViewerFromUrl(
                                                    url: context
                                                        .read<EventControler>()
                                                        .selectedList!
                                                        .eventsMediaMaps[index]
                                                        .mediaUrl,
                                                    appbarreq: false,
                                                    title: 'Event',
                                                  ),
                                                  // NetworkPDF(url:context.read<EventControler>().selectedList!.eventsMediaMaps[index].mediaUrl),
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
                                                      //               .read<EventControler>()
                                                      //               .gotoMedia(urls);
                                                      context
                                                          .read<
                                                              EventControler>()
                                                          .gotoviePage(context
                                                              .read<
                                                                  EventControler>()
                                                              .selectedList!
                                                              .eventsMediaMaps[index]);
                                                      context
                                                          .read<
                                                              EventControler>()
                                                          .selectMedia(index);
                                                    },
                                                    child: Container(
                                                      width: ScreenSpace.width(
                                                              context) *
                                                          0.3,
                                                      height: ScreenSpace
                                                              .bodyheight(
                                                                  context) *
                                                          0.15,
                                                      // color: Colors.red,
                                                    ),
                                                  )
                                                ],
                                              )
                                            : InkWell(
                                                onTap: () {
                                                  List<MediaFiles> urls = [];
                                                  //   st((){
                                                  for (int i = 0;
                                                      i <
                                                          context
                                                              .read<
                                                                  EventControler>()
                                                              .selectedList!
                                                              .eventsMediaMaps
                                                              .length;
                                                      i++) {
                                                    if (!context
                                                        .read<EventControler>()
                                                        .selectedList!
                                                        .eventsMediaMaps[i]
                                                        .mediaUrl
                                                        .toString()
                                                        .toLowerCase()
                                                        .contains('pdf')) {
                                                      urls.add(MediaFiles(
                                                          mediaType: context
                                                              .read<
                                                                  EventControler>()
                                                              .selectedList!
                                                              .eventsMediaMaps[
                                                                  i]
                                                              .mediaType,
                                                          mediaUrl: context
                                                              .read<
                                                                  EventControler>()
                                                              .selectedList!
                                                              .eventsMediaMaps[
                                                                  i]
                                                              .mediaUrl));
                                                    }
                                                  }

                                                  context
                                                      .read<EventControler>()
                                                      .gotoMedia(urls);
                                                  // context
                                                  //     .read<EventControler>()
                                                  //     .gotoviePage(context
                                                  //         .read<EventControler>()
                                                  //         .selectedList!
                                                  //         .eventsMediaMaps[index]);

                                                  //    context.read<EventControler>().selectMedia(index);
                                                  //  Get.to(()=>PhotofilePageNetwork(url: context.read<EventControler>().projectMedialist[index].mediaUrl,
                                                  // ));
                                                },
                                                child: Image.network(
                                                  context
                                                      .read<EventControler>()
                                                      .selectedList!
                                                      .eventsMediaMaps[index]
                                                      .mediaUrl,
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
                            //   //
                            //  Text("Recent comment", style:  theme.textTheme.titleLarge),
                            //   const SizedBox(height: 16.0),
                            //   CommentTile(context.watch<EventControler>().cm!),
                            //   const SizedBox(height: 16.0),
                            //   ChicButton(
                            //     icon: Icons.comment,
                            //     caption: "Show Comments",
                            //     callback: () {
                            //       Get.to(CommentsPageEvents());
                            //     },
                            //   ),
                            //   const SizedBox(height: 16.0),
                            //   Text("Content", style:  theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  )),
      ),
      floatingActionButton: UserDetails.designationId != 2 &&
              UserDetails.designationId != 3 &&
              UserDetails.designationId != 6 &&
              UserDetails.designationId != 4
          ? null
          : FloatingActionButton(
              onPressed: () {
                Get.to(() => Eventcreations(
                          titles: 'Event Edit Page',
                          selectedList:
                              context.read<EventControler>().selectedList!,
                        ))!
                    .then((value) {
                  context.read<EventCrtCon>().refreshafterUpdate();
                });
              },
              child: Icon(Icons.edit),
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
              child: (context
                          .watch<EventControler>()
                          .selectedList!
                          .eventsMediaMaps
                          .isNotEmpty &&
                      context
                              .watch<EventControler>()
                              .selectedList!
                              .eventsMediaMaps[
                                  context.watch<EventControler>().selectedMedia]
                              .mediaType ==
                          1)
                  ? PDFViewerFromUrl(
                      url: context
                          .watch<EventControler>()
                          .selectedList!
                          .eventsMediaMaps[
                              context.watch<EventControler>().selectedMedia]
                          .mediaUrl,
                      appbarreq: false,
                      title: 'Event',
                    )
                  : (context
                              .watch<EventControler>()
                              .selectedList!
                              .eventsMediaMaps
                              .isNotEmpty &&
                          context
                                  .watch<EventControler>()
                                  .selectedList!
                                  .eventsMediaMaps[context
                                      .watch<EventControler>()
                                      .selectedMedia]
                                  .mediaType ==
                              2)
                      ? ThumnailPageNetwork(
                          url: context
                              .read<EventControler>()
                              .selectedList!
                              .eventsMediaMaps[
                                  context.watch<EventControler>().selectedMedia]
                              .mediaUrl)
                      : Image.network(
                          context
                              .read<EventControler>()
                              .selectedList!
                              .eventsMediaMaps[
                                  context.watch<EventControler>().selectedMedia]
                              .mediaUrl,
                          fit: BoxFit.cover,
                        ),
            );
          },
        ),
      ),
    );
  }

  ClipRRect _postImagesPager2() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(20.0),
        bottomRight: Radius.circular(20.0),
      ),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: PageView.builder(
          pageSnapping: true,
          itemCount: 1,
          itemBuilder: (context, index) {
            return context.watch<EventControler>().selectedMediaMap == null
                ? Container()
                : GestureDetector(
                    onTap: () {
                      // cubit.photoBrowser(context, state.postImages[index]);
                    },
                    child: (context.watch<EventControler>().selectedMediaMap !=
                                null &&
                            context
                                    .watch<EventControler>()
                                    .selectedMediaMap!
                                    .mediaType ==
                                1)
                        ?

                        // HrmlViewer(url: context.watch<EventControler>().selectedMediaMap!.mediaUrl)
                        // NetworkPDF(url: context.watch<EventControler>().selectedMediaMap!.mediaUrl)
                        PDFViewerFromUrl(
                            url: context
                                .watch<EventControler>()
                                .selectedMediaMap!
                                .mediaUrl,
                            appbarreq: false,
                            title: 'Event',
                          )
                        : (context.watch<EventControler>().selectedMediaMap !=
                                    null &&
                                context
                                        .watch<EventControler>()
                                        .selectedMediaMap!
                                        .mediaType ==
                                    2)
                            ? ThumnailPageNetwork(
                                url: context
                                    .watch<EventControler>()
                                    .selectedMediaMap!
                                    .mediaUrl)
                            : Image.network(
                                context
                                    .read<EventControler>()
                                    .selectedMediaMap!
                                    .mediaUrl,
                                fit: BoxFit.cover,
                              ),
                  );
          },
        ),
      ),
    );
  }
}
// Stack(
//                         children: [
//                         //  _postImagesPager2(),
//                         ClipRRect(
//       borderRadius: const BorderRadius.only(
//         bottomLeft: Radius.circular(20.0),
//         bottomRight: Radius.circular(20.0),
//       ),
//       child: AspectRatio(
//         aspectRatio: 1.0,
//         child:

//          PageView.builder(
//               pageSnapping: true,
//               itemCount:1,
//               itemBuilder: (context, index) {
//                 return
//                 context.watch<EventControler>().selectedMediaMap == null?
//          Container()
//          :

//                 GestureDetector(
//                   onTap: () {
//                    // cubit.photoBrowser(context, state.postImages[index]);
//                   },
//                   child:
//                      ( context.watch<EventControler>().selectedMediaMap!= null &&
//      context.watch<EventControler>().selectedMediaMap!.mediaType == 1)?

//     // HrmlViewer(url: context.watch<EventControler>().selectedMediaMap!.mediaUrl)
//  // NetworkPDF(url: context.watch<EventControler>().selectedMediaMap!.mediaUrl)
//  PDFViewerFromUrl(url:context.watch<EventControler>().selectedMediaMap!.mediaUrl ,)
//      :(
//       context.watch<EventControler>().selectedMediaMap!=null &&
//      context.watch<EventControler>().selectedMediaMap!.mediaType == 2)?
//     // ThumnailPageNetwork(url: context.watch<EventControler>().selectedMediaMap!.mediaUrl)
//    Container()
//      :
//                    Image.network(
//                    context.read<EventControler>().selectedMediaMap!.mediaUrl,
//                     fit: BoxFit.cover,
//                   ),
//                 );
//               },
//         ),
//       ),
//     ),

//    Positioned(
//                                 top:ScreenSpace.bodyheight(context)*0.45,
//                                 left:ScreenSpace.width(context)*0.7,
//                                 child: Container(
//                                   child: ElevatedButton(
//                                     onPressed: (){
//                                Get.to(()=>
//                                PDFViewerFromUrl(url:context.watch<EventControler>().selectedMediaMap!.mediaUrl)
//                               // FullViewPDF(document: context.read<Bookcontroller>().pdfDocument, title: 'PDF Viewer')
//                                );
//                                //PDFScreen(path:file!.path,isfullview: true,));
//                                   }, child: Text("View",
//                                   style: theme.textTheme.bodySmall?.copyWith(
//                                     color: Colors.white
//                                   ),
//                                   )),
//                                 ),
//                               )
//                         ],
//                       ),
