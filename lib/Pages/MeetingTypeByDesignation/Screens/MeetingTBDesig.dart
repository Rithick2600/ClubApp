
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/MeetingTypeByDesignation/Widgets/MeetingTypeDialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/MeetingTypeDesignation.dart';
import '../../../Widgets/NewAppBar.dart';

class MeetingTBPage extends StatefulWidget {
  MeetingTBPage({super.key, required this.title});
  final String title;
  @override
  State<MeetingTBPage> createState() => _MeetingTBPageState();
}

class _MeetingTBPageState extends State<MeetingTBPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MeetingTypeDesignation>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          widget.title,
          theme,
          context,
        ),
        body: context.watch<MeetingTypeDesignation>().meetingDesign.isEmpty
            ? Center(child: CircularProgressIndicator())
            : Container(
                width: ScreenSpace.width(context),
                padding: EdgeInsets.symmetric(
                    vertical: ScreenSpace.bodyheight(context) * 0.01,
                    horizontal: ScreenSpace.width(context) * 0.01),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: context
                            .watch<MeetingTypeDesignation>()
                            .meetingDesign
                            .length,
                        itemBuilder: (BuildContext context, int index) {
                          return Container(
                            // margin: const EdgeInsets.only(bottom:10.0),
                            padding: EdgeInsets.symmetric(
                                vertical:
                                    ScreenSpace.bodyheight(context) * 0.01,
                                horizontal: ScreenSpace.width(context) * 0.01),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10.0)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        Stack(
                                          children: [
                                            Container(
                                                alignment: Alignment.center,
                                                width: ScreenSpace.bodyheight(
                                                        context) *
                                                    0.06,
                                                height: ScreenSpace.bodyheight(
                                                        context) *
                                                    0.06,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.grey[200]),
                                                padding: EdgeInsets.all(10),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.padding_outlined,
                                                    color: theme.primaryColor,
                                                    size:
                                                        ScreenSpace.bodyheight(
                                                                context) *
                                                            0.04,
                                                  ),
                                                )),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                        width:
                                            ScreenSpace.width(context) * 0.03),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width:
                                              ScreenSpace.width(context) * 0.8,
                                          child: Text(
                                            context
                                                .watch<MeetingTypeDesignation>()
                                                .meetingDesign[index]
                                                .designation
                                                .toString(),
                                            style: theme.textTheme.titleMedium
                                                ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            List<MeetingSelection> data = [];
                                            context
                                                  .read<MeetingTypeDesignation>()
                                                  .meetingtypeValue.map((e) => data.add(MeetingSelection(
                                                    meetingName: e.value, selection: 0))).toList();
                 
                                           
                                            showDialog<void>(
                                                context: context,
                                                builder: (_) {
                                                  return MeetingDialog(data: data,index: index,);
                                                });
                                          },
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            width: ScreenSpace.width(context) *
                                                0.8,
                                            height: ScreenSpace.bodyheight(
                                                    context) *
                                                0.05,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 2, horizontal: 4),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: theme.primaryColor),
                                            ),
                                           child: Text(context
                                                .watch<MeetingTypeDesignation>()
                                                .meetingDesign[index].meetingDescription.toString())
                                            // DropdownButton(
                                            //   underline: SizedBox(),
                                            //   hint: Text(
                                            //     "Meeting: ",
                                            //     style: theme.textTheme.bodySmall!
                                            //         .copyWith(
                                            //             color:
                                            //                 theme.primaryColor),
                                            //   ),
                                            //   value: context
                                            //       .read<MeetingTypeDesignation>()
                                            //       .meetingDesign[index]
                                            //       .meetingDescription.isEmpty ? null:
                                            //       context
                                            //       .read<MeetingTypeDesignation>()
                                            //       .meetingDesign[index]
                                            //       .meetingDescription,
                                            //        icon: Icon(
                                            //     Icons.arrow_drop_down,
                                            //     color: theme.primaryColor,
                                            //   ),
                                            //   iconSize: 30,
                                            //   style: theme.textTheme.bodySmall!
                                            //       .copyWith(
                                            //           color: theme.primaryColor),
                                            //   isExpanded: true,
                                            //   onChanged: (val) {
                                            //     context
                                            //       .read<MeetingTypeDesignation>()
                                            //       .changeMeetingType(
                                            //         context
                                            //       .read<MeetingTypeDesignation>()
                                            //       .meetingDesign[index].id,
                                            //       val.toString()
                                            //       ,index
                                            //      // meetingDesign[index].meetings
                                            //       );},
                                            //   items: context
                                            //       .read<MeetingTypeDesignation>()
                                            //       .meetingtypeValue
                                            //       .map((e) {
                                            //     return DropdownMenuItem(
                                            //         value: e.value,
                                            //         child: Text(
                                            //           e.value
                                            //               .toString(),
                                            //           style: theme
                                            //               .textTheme.bodySmall!
                                            //               .copyWith(
                                            //                   color: theme
                                            //                       .primaryColor),
                                            //         ));
                                            //   }).toList(),
                                            // ),
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ));
  }
}
