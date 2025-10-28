// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/EditPages/MeetingEdit/Screen/MeetingEditPage.dart';
import 'package:clubapp/Pages/PostingPages/MeetingCreation/Screen/MeetingCreation.dart';
// import 'package:clubapp/Controllers/Projects.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Controllers/CreationController/MeetingCreateController.dart';
import '../../../Controllers/MeetingCont.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Projects/Widgets/chic_button.dart';
import '../Widgets/MeetingMembers.dart';

class MeetingsDetailsPage extends StatelessWidget {
  MeetingsDetailsPage({
    super.key,
    required this.titles,
  });

  final String titles;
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
      body: SizedBox(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child: context.watch<MeetingCon>().selectedMeeting == null ||
                context.watch<MeetingCon>().cmdApicall == false
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    //  Stack(
                    //       children: [
                    //         _postImagesPager(),
                    //       ],
                    //     ),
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
                              context.read<MeetingCon>().selectedMeeting!.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                  // fontWeight: FontWeight.w800
                                  )),
                          const SizedBox(height: 16.0),
                          // Text(
                          //   "${context.read<MeetingCon>().selectedMeeting!.createdByName} | ${context.read<MeetingCon>().config.alignDateT(context.read<MeetingCon>().selectedMeeting!.createdOn)}",
                          //   textAlign: TextAlign.right,
                          //   style: theme.textTheme.bodyMedium?.copyWith(
                          //     color: theme.primaryColor
                          //   ),
                          // ),
                          // const SizedBox(height: 16.0),
                          // Text(
                          //     "${context.watch<MeetingCon>().selectedMeeting!.description}",
                          //     style:  theme.textTheme.bodyMedium),
                          // const SizedBox(height: 16.0),
                          //New changes
                          //  Text(
                          //  "Meeting Details",
                          //  style:  theme.textTheme.titleLarge),
                          //  const SizedBox(height: 16.0),
                          Container(
                            // margin: EdgeInsets.all(margin),
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(08.0)),
                                color: theme.cardColor,
                                boxShadow: [
                                  BoxShadow(color: Colors.grey, blurRadius: 5)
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
                                          width:
                                              ScreenSpace.width(context) * 0.25,
                                          child: Text("Meeting Date"),
                                        ),
                                         Container(
                                          // width:
                                          //     ScreenSpace.width(context) * 0.25,
                                          child: Text(": "),
                                        ),
                                        Container(
                                          width:
                                              ScreenSpace.width(context) * 0.4,
                                          child: Text(
                                            "${context.read<MeetingCon>().config.alignDateT(context.read<MeetingCon>().selectedMeeting!.meetingTs)}",
                                            //textAlign: TextAlign.right,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                                    color: theme.primaryColor),
                                          ),
                                        )
                                      ],
                                    ),
                                    UserDetails.designationId == 2 ||
                                            UserDetails.designationId == 3 ||
                                            UserDetails.designationId == 6 ||
                                            UserDetails.designationId == 4
                                        ? InkWell(
                                            onTap: () {
                                              print('tets:' +
                                                  context
                                                      .read<MeetingCon>()
                                                      .selectedMeeting!
                                                      .meetingType
                                                      .toString());
                                              if (context
                                                      .read<MeetingCon>()
                                                      .selectedMeeting!
                                                      .meetingType !=
                                                  7) {
                                                Share.share(context
                                                    .read<MeetingCon>()
                                                    .sharetext(context
                                                        .read<MeetingCon>()
                                                        .selectedMeeting!));
                                              } else {
                                                Share.share(context
                                                    .read<MeetingCon>()
                                                    .sharetext_ONLINE(context
                                                        .read<MeetingCon>()
                                                        .selectedMeeting!));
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
                                const SizedBox(height: 20.0),

                                Row(
                                  children: [
                                    Container(
                                      width: ScreenSpace.width(context) * 0.25,
                                      child: Text('Meeting Time'),
                                    ),
                                    Container(
                                          // width:
                                          //     ScreenSpace.width(context) * 0.25,
                                          child: Text(": "),
                                        ),
                                    Container(
                                      width: ScreenSpace.width(context) * 0.4,
                                      child: Text(
                                        " ${context.read<MeetingCon>().config.splitTime24HrTo12(context.read<MeetingCon>().selectedMeeting!.meetingTs)}",
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                color: theme.primaryColor),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 20.0),
                                // Text(
                                //   "Last date to register - 22-06-2022",
                                //   style: theme.textTheme.bodyMedium?.copyWith(color: theme.primaryColor ),
                                // ),
                                //  const SizedBox(height: 10.0),
                                context
                                            .watch<MeetingCon>()
                                            .selectedMeeting!
                                            .meetingType !=
                                        6
                                    ? Row(
                                        children: [
                                          Container(
                                            width: ScreenSpace.width(context) *
                                                0.25,
                                            child: Text("Link"),
                                          ),
                                          Container(
                                          // width:
                                          //     ScreenSpace.width(context) * 0.25,
                                          child: Text(": "),
                                        ),
                                          InkWell(
                                            onTap: () {
                                              context
                                                  .read<MeetingCon>()
                                                  .config
                                                  .launchInWebViewadrees(
                                                      Uri.parse(context
                                                          .read<MeetingCon>()
                                                          .selectedMeeting!
                                                          .meetingUrl));
                                            },
                                            child: Container(
                                              width:
                                                  ScreenSpace.width(context) *
                                                      0.56,
                                              child: Text(
                                                "${context.watch<MeetingCon>().selectedMeeting!.meetingUrl}",
                                                style: theme
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color: Colors.blue,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : Container(),
                                const SizedBox(height: 20.0),
                                context
                                            .watch<MeetingCon>()
                                            .selectedMeeting!
                                            .meetingType !=
                                        7
                                    ? Row(
                                        children: [
                                          Container(
                                            width: ScreenSpace.width(context) *
                                                0.25,
                                            child: Text("Venue: "),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              context
                                                  .read<MeetingCon>()
                                                  .config
                                                  .launchInWebViewadrees(Uri.parse(
                                                      "https://www.google.com/maps/search/?api=1&query=${context.read<MeetingCon>().selectedMeeting!.venue}"));
                                            },
                                            child: Container(
                                              width:
                                                  ScreenSpace.width(context) *
                                                      0.58,
                                              child: Text(
                                                "${context.watch<MeetingCon>().selectedMeeting!.venue..replaceAll(",", "\n")}",
                                                style: theme
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color: Colors.blue,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : Container(),
                                const SizedBox(height: 10.0),
                                Container(
                                  width: ScreenSpace.width(context),
                                  padding: EdgeInsets.only(
                                      top: 1, left: 10, right: 10),
                                  decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                            width: 1,
                                            color: theme.primaryColor)),
                                    //borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: DropdownButton(
                                    underline: SizedBox(),
                                    hint: Text(
                                      "Select Attendance",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(color: theme.primaryColor),
                                    ),
                                    value: context
                                        .read<MeetingCon>()
                                        .selectedattenDance,
                                    icon: Icon(
                                      Icons.arrow_drop_down,
                                      color: theme.primaryColor,
                                    ),
                                    iconSize: 30,
                                    style: theme.textTheme.bodySmall!
                                        .copyWith(color: theme.primaryColor),
                                    isExpanded: true,
                                    onChanged: (val) {
                                      print(val);

                                      context
                                          .read<MeetingCon>()
                                          .choosedAttending(val.toString());
                                    },
                                    items: context
                                        .read<MeetingCon>()
                                        .atteningList
                                        .map((e) {
                                      return DropdownMenuItem(
                                          value: "$e",
                                          child: Text(
                                            e.toString(),
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    color: theme.primaryColor),
                                          ));
                                    }).toList(),
                                  ),
                                ),
                                context.read<MeetingCon>().selectedattenDance ==
                                            null ||
                                        context
                                                .read<MeetingCon>()
                                                .selectedattenDance!
                                                .toLowerCase() ==
                                            'not attending'
                                    ? SizedBox()
                                    : context
                                                .watch<MeetingCon>()
                                                .selectedMeeting!
                                                .meetingType !=
                                            7
                                        ? Column(
                                            children: [
                                              SizedBox(
                                                  height:
                                                      ScreenSpace.bodyheight(
                                                              context) *
                                                          0.01),
                                              // context.read<MeetingCon>().foodList.length>1?
                                              Container(
                                                width:
                                                    ScreenSpace.width(context),
                                                padding: EdgeInsets.only(
                                                    top: 1,
                                                    left: 10,
                                                    right: 10),
                                                decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          width: 1,
                                                          color: theme
                                                              .primaryColor)),
                                                  //borderRadius: BorderRadius.circular(8)
                                                ),
                                                child: DropdownButton(
                                                  underline: SizedBox(),
                                                  hint: Text(
                                                    "Select Food type",
                                                    style: theme
                                                        .textTheme.bodyMedium!
                                                        .copyWith(
                                                            color: theme
                                                                .primaryColor),
                                                  ),
                                                  value: context
                                                      .read<MeetingCon>()
                                                      .selectedFood,
                                                  icon: Icon(
                                                    Icons.arrow_drop_down,
                                                    color: theme.primaryColor,
                                                  ),
                                                  iconSize: 30,
                                                  style: theme
                                                      .textTheme.bodySmall!
                                                      .copyWith(
                                                          color: theme
                                                              .primaryColor),
                                                  isExpanded: true,
                                                  onChanged: (val) {
                                                    context
                                                        .read<MeetingCon>()
                                                        .choosedFood(
                                                            val.toString());
                                                  },
                                                  items: context
                                                      .read<MeetingCon>()
                                                      .foodList
                                                      .map((e) {
                                                    return DropdownMenuItem(
                                                        value: "$e",
                                                        child: Text(
                                                          e.toString(),
                                                          style: theme.textTheme
                                                              .bodyMedium!
                                                              .copyWith(
                                                                  color: theme
                                                                      .primaryColor),
                                                        ));
                                                  }).toList(),
                                                ),
                                              )
                                              // : Container(
                                              //   width: ScreenSpace.width(context),
                                              //   padding: EdgeInsets.only(top: 10, left: 10, right: 10,bottom: 10),
                                              //   decoration: BoxDecoration(
                                              //       border: Border(
                                              //         bottom: BorderSide(
                                              //           width: 1,
                                              //           color: theme.primaryColor)
                                              //       ),
                                              //       //borderRadius: BorderRadius.circular(8)
                                              //       ),
                                              //   child: Text("${ context.watch<MeetingCon>().foodList.first}",
                                              //   style: theme.textTheme.bodyMedium!.copyWith(
                                              //       color: theme.primaryColor
                                              //     ),
                                              //   )
                                              // )   ,
                                            ],
                                          )
                                        : Container(),
                                SizedBox(
                                    height:
                                        ScreenSpace.bodyheight(context) * 0.01),
                              ],
                            ),
                          ),
                          // const SizedBox(height: 16.0),
                          //
                          //  Text("Recent comment", style:  theme.textTheme.titleLarge),
                          //   const SizedBox(height: 16.0),
                          //   CommentTileMeeting( cmt: context.read<MeetingCon>().lastcmd,),
                          //   const SizedBox(height: 16.0),
                          //   ChicButton(
                          //     icon: Icons.comment,
                          //     caption: "Show Comments",
                          //     callback: () {
                          //       Get.to(CommentsPageMeetings());
                          //     },
                          //   ),
                          //   const SizedBox(height: 16.0),
                          //   Text("Content", style:  theme.textTheme.bodyMedium),

                          // media

                          //  SizedBox(
                          //           width: ScreenSpace.width(context),
                          //           height: ScreenSpace.bodyheight(context)*0.15,
                          //   child: ListView.builder(
                          //     shrinkWrap: true,
                          //     scrollDirection: Axis.horizontal,
                          //     itemCount: context.watch<MeetingCon>().selectedMeeting !=null?
                          //     context.watch<MeetingCon>().selectedMeeting!.meetingMediaMaps .length:0,
                          //     itemBuilder: (BuildContext context, int index) {
                          //       return  Container(
                          //             margin: EdgeInsets.symmetric(
                          //               horizontal: ScreenSpace.width(context)*0.02
                          //             ),
                          //                   width: ScreenSpace.width(context)*0.3,
                          //                  decoration: BoxDecoration(
                          //                   border: Border.all(color:
                          //                  context.read<MeetingCon>().selectedMeeting!.meetingMediaMaps[index].isSelected == 1?
                          //                    Colors.red
                          //                    :Colors.white
                          //                    ),
                          //                  color: Colors.white),
                          //                   child:
                          //                      InkWell(
                          //                       onTap:() {
                          //                            context.read<MeetingCon>().gotoviewMediaPage(context.read<MeetingCon>().selectedMeeting!.meetingMediaMaps[index]);
                          //                       },
                          //                        child:  Image.network(
                          //                         context.read<MeetingCon>().selectedMeeting!.meetingMediaMaps[index].mediaUrl,
                          //                   fit:BoxFit.cover,
                          //                   width: ScreenSpace.width(context)*0.3 ,
                          //                   height: ScreenSpace.bodyheight(context)*0.15,)
                          //                      ) ,
                          //                 );
                          //     },
                          //   ),
                          // ),
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              context
                                          .watch<MeetingCon>()
                                          .selectedMeeting!
                                          .meetingType !=
                                      7
                                  ? (context
                                              .read<MeetingCon>()
                                              .foodList
                                              .length ==
                                          2
                                      ? Row(
                                          children: [
                                            Container(
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                  color: Colors.grey[50],
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomRight:
                                                        Radius.circular(6),
                                                    topRight:
                                                        Radius.circular(6),
                                                  ),
                                                  border: Border.all(
                                                      color: Colors.grey,
                                                      width: 0.2)),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    'Veg',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                  const SizedBox(width: 8.0),
                                                  Text(
                                                    context
                                                                .watch<
                                                                    MeetingCon>()
                                                                .attendCounts !=
                                                            null
                                                        ? context
                                                            .watch<MeetingCon>()
                                                            .attendCounts!
                                                            .vegpreferancecount
                                                            .toString()
                                                        : '0',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 10.0),
                                            Container(
                                              alignment: Alignment.center,
                                              // width: ScreenSpace.width(context)*0.2,
                                              padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                  color: Colors.grey[50],
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomRight:
                                                        Radius.circular(6),
                                                    topRight:
                                                        Radius.circular(6),
                                                  ),
                                                  border: Border.all(
                                                      color: Colors.grey,
                                                      width: 0.2)),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    'Non Veg',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                  const SizedBox(width: 8.0),
                                                  Text(
                                                    context
                                                                .watch<
                                                                    MeetingCon>()
                                                                .attendCounts !=
                                                            null
                                                        ? context
                                                            .watch<MeetingCon>()
                                                            .attendCounts!
                                                            .nonvegpreferanceCount
                                                            .toString()
                                                        : '0',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                      : Container(
                                          child: context
                                                      .read<MeetingCon>()
                                                      .foodList
                                                      .isNotEmpty &&
                                                  context
                                                          .read<MeetingCon>()
                                                          .foodList[0]
                                                          .toLowerCase() ==
                                                      'veg'
                                              ? Container(
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                      color: Colors.grey[50],
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        bottomRight:
                                                            Radius.circular(6),
                                                        topRight:
                                                            Radius.circular(6),
                                                      ),
                                                      border: Border.all(
                                                          color: Colors.grey,
                                                          width: 0.2)),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        'Veg',
                                                        style: theme.textTheme
                                                            .bodySmall,
                                                      ),
                                                      const SizedBox(
                                                          width: 8.0),
                                                      Text(
                                                        context
                                                                    .watch<
                                                                        MeetingCon>()
                                                                    .attendCounts !=
                                                                null
                                                            ? context
                                                                .watch<
                                                                    MeetingCon>()
                                                                .attendCounts!
                                                                .vegpreferancecount
                                                                .toString()
                                                            : '0',
                                                        style: theme.textTheme
                                                            .bodySmall,
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : Container(
                                                  alignment: Alignment.center,
                                                  // width: ScreenSpace.width(context)*0.2,
                                                  padding: EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                      color: Colors.grey[50],
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        bottomRight:
                                                            Radius.circular(6),
                                                        topRight:
                                                            Radius.circular(6),
                                                      ),
                                                      border: Border.all(
                                                          color: Colors.grey,
                                                          width: 0.2)),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        'Non Veg',
                                                        style: theme.textTheme
                                                            .bodySmall,
                                                      ),
                                                      const SizedBox(
                                                          width: 8.0),
                                                      Text(
                                                        context
                                                                    .watch<
                                                                        MeetingCon>()
                                                                    .attendCounts !=
                                                                null
                                                            ? context
                                                                .watch<
                                                                    MeetingCon>()
                                                                .attendCounts!
                                                                .nonvegpreferanceCount
                                                                .toString()
                                                            : '0',
                                                        style: theme.textTheme
                                                            .bodySmall,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                        ))
                                  : Container(),
                              SizedBox(width: 10.0),
                              Container(
                                alignment: Alignment.center,
                                // width: ScreenSpace.width(context)*0.2,
                                padding: EdgeInsets.all(10),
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
                                    Text(
                                      'Total attendings',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                    const SizedBox(width: 8.0),
                                    Text(
                                      context
                                                  .watch<MeetingCon>()
                                                  .attendCounts !=
                                              null
                                          ? context
                                              .watch<MeetingCon>()
                                              .attendCounts!
                                              .meetingcount
                                              .toString()
                                          : '0',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          //        Wrap(
                          //           spacing: 8.0, // width
                          //           runSpacing: 8.0, // height
                          //           children: listContainersProduct(theme, context)),
                          //  SizedBox(height: 20,),
                          context.read<MeetingCon>().selectedattenDance ==
                                  'ATTENDING'
                              ? ChicButton(
                                  icon: Icons.account_circle_rounded,
                                  caption: "Show members",
                                  callback: () {
                                    Get.to(MeetingMembersDetails(
                                      title: 'Meetings',
                                    ));
                                  },
                                )
                              : Container()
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
                Get.to(() => Meetingcreations
                            //MeetingEditPage
                            (
                          titles: "Meeting Edit",
                          selectedMeeting:
                              context.watch<MeetingCon>().selectedMeeting!,
                        ))!
                    .then((value) {
                  context.read<MeetingCreatCon>().refreshafterUpdate();
                });
              },
              child: Icon(Icons.edit),
            ),
    );
  }

  // show members attending

  List<Widget> listContainersProduct(ThemeData theme, BuildContext context) {
    return List.generate(
      context.watch<MeetingCon>().memberlist.length > 3
          ? 3
          : context.watch<MeetingCon>().memberlist.length,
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
                      .watch<MeetingCon>()
                      .memberlist[index]
                      .meetingmemberlist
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
