// ignore_for_file: sort_child_properties_last, prefer_const_constructors, unused_local_variable

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/dynamic_link_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Models/ServiceModels/FundModel/FundModel.dart';
import '../../FunRaising/Widgets/AmountDialog.dart';

class NewFundTile extends StatelessWidget {
  const NewFundTile(
      {super.key,
      required this.theme,
      required this.post,
      required this.isActive});

  final ThemeData theme;
  final FundByPidm post;
  final isActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<FunRsPCont>().gotoFPDetailsPage(post, isActive);
      },
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10))),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    width: ScreenSpace.width(context),
                    height: ScreenSpace.bodyheight(context) * 0.3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(100)),
                      color: Colors.grey[200],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      child: post.media_Url == 'null' ||
                              post.media_Url.contains("mp4") ||
                              post.media_Url.contains("pdf")
                          ? Image.asset(
                              "assets/donate.jpg",
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              post.media_Url,
                              fit: BoxFit.cover,
                            ),
                    ),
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
                            border: Border.all(color: Colors.red, width: 0.2)),
                        child: Text(
                          'Tax Benefits available',
                          style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ))
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      width: ScreenSpace.width(context),
                      child: LinearPercentIndicator(
                        padding: EdgeInsets.zero,
                        percent: post.percent / 100,
                        lineHeight: 6,
                        backgroundColor: Colors.red[50],
                        progressColor: Colors.red[900],
                      ),
                    ),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Container(
                      child: Text(post.title,
                          style: theme.textTheme.titleLarge?.copyWith(
                              color: post.viewedByMember == 0
                                  ? theme.primaryColor
                                  : Colors.black,
                              fontWeight: FontWeight.bold)),
                    ),

                    // SizedBox(
                    //   height: 20,
                    // ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    // Container(
                    //   padding: EdgeInsets.all(6),
                    //   decoration: BoxDecoration(
                    //       color: Colors.grey[50],
                    //       borderRadius: BorderRadius.only(
                    //         bottomRight: Radius.circular(6),
                    //         topRight: Radius.circular(6),
                    //       ),
                    //       border:
                    //           Border.all(color: Colors.grey, width: 0.2)),
                    //   child: Text(
                    //     post.createdByName,
                    //     style: theme.textTheme.bodySmall?.copyWith(
                    //         //color: Colors.red,
                    //         //fontWeight: FontWeight.bold
                    //         ),
                    //   ),
                    // ),

                    //   ],
                    // ),

                    SizedBox(
                      height: 10,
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
                              border:
                                  Border.all(color: Colors.grey, width: 0.2)),
                          child: Row(
                            children: [
                              Icon(
                                Icons.remove_red_eye,
                                size: 20.0,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 8.0),
                              Text(
                                post.viewCnt.toString(),
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(
                        //   width: ScreenSpace.width(context) * 0.05,
                        // ),
                        InkWell(
                          onTap: () {
                            showWarningDialog(context, post.id.toString());
                            // Share.share(
                            //     context.read<FunRsPCont>().sharetext(post));
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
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
                        ),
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
                              border:
                                  Border.all(color: Colors.grey, width: 0.2)),
                          child: Text(
                            //
                            context
                                .read<FunRsPCont>()
                                .config
                                .alignDateT(post.projectDt),
                            style: theme.textTheme.bodySmall?.copyWith(),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: 10,
                    ),

                    Container(
                      width: ScreenSpace.width(context),
                      child: ElevatedButton(
                        onPressed: () {
                          // showDialog(context);
                          context.read<FunRsPCont>().resetdialog();
                          showDialog<void>(
                              context: context,
                              builder: (_) {
                                return AmountDialog(
                                  id: post.id,
                                  titlel: post.title,
                                );
                              }).then((value) {
                            if (context.read<FunRsPCont>().isPaidSuccess ==
                                true) {
                              context.read<FunRsPCont>().postview(post.id);
                              Get.offAllNamed(RoutesName.dashboard);
                            }
                            // context.read<FunRsPCont>().refreshList();
                          });
                        },
                        child: Text(
                          'Donate Now',
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void showWarningDialog(BuildContext context, String fundId) async {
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
                          await dHelper.createDYLinkFundTrnsPage('$fundId');
                      Share.share(context
                          .read<FunRsPCont>()
                          .sharetextMember(post, dynamicfundLink));
                      Get.back();
                    },
                    child: Text('Member')),
              ),
              Container(
                width: ScreenSpace.width(context) * 0.3,
                child: ElevatedButton(
                    onPressed: () {
                      Share.share(
                          context.read<FunRsPCont>().sharetextNon_Member(post));
                      Get.back(); // context.read<BookCrtCon>().deletebookApi(widget.data!.id);
                    },
                    child: Text('Non-Member')),
              )
            ],
          ),
        ));
  }
}
