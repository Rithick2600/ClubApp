import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../Constant/ScreenSpace.dart';
import '../../../Controllers/DesignationController.dart';

class MeetingsIdsPage extends StatefulWidget {
  const MeetingsIdsPage({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  State<MeetingsIdsPage> createState() => _MeetingsIdsPageState();
}

class _MeetingsIdsPageState extends State<MeetingsIdsPage> {
  @override
  Widget build(BuildContext context) {
    return 
     (context.watch<DesignationController>().meetingtype.isEmpty &&
     context.watch<DesignationController>(). apicalledmeet.isEmpty)
          ?  Center(child: CircularProgressIndicator()):
          (context.watch<DesignationController>().meetingtype.isEmpty &&
     context.watch<DesignationController>(). apicalledmeet.isNotEmpty)
          ? Center(child: Text(context.read<DesignationController>().apicalledmeet))
         :
    
    Container(
       width: ScreenSpace.width(context),
    //  padding: Paddings.padding2(context),
    padding: EdgeInsets.symmetric(vertical: 10,
    horizontal: 5
    ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: context
                  .watch<DesignationController>()
                  .meetingtype
                  .length,
              // physics: NeverScrollableScrollPhysics(),
              // shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  // margin: const EdgeInsets.only(bottom:10.0),
                  padding: EdgeInsets.symmetric(
                      vertical:
                          ScreenSpace.bodyheight(context) * 0.01,
                      horizontal:
                          ScreenSpace.width(context) * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                        Radius.circular(10.0)),
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                      alignment: Alignment.center,
                                      width:
                                          ScreenSpace.bodyheight(
                                                  context) *
                                              0.06,
                                      height:
                                          ScreenSpace.bodyheight(
                                                  context) *
                                              0.06,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.grey[200]),
                                      padding: EdgeInsets.all(10),
                                      child: Center(
                                        child: Icon(
                                          Icons
                                              .dashboard_customize_rounded,
                                          color: widget.theme.primaryColor,
                                          size: ScreenSpace
                                                  .bodyheight(
                                                      context) *
                                              0.04,
                                        ),
                                      )),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(
                              width: ScreenSpace.width(context) *
                                  0.06),
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: ScreenSpace.width(context)*0.68,
                                child: Text(
                                  context
                                      .watch<DesignationController>()
                                      .meetingtype[index]
                                      .meetingDescription,
                                  style: widget.theme.textTheme.titleMedium
                                      ?.copyWith(
                                          color: Colors.black,
                                          fontWeight:
                                              FontWeight.bold),
                                ),
                              ),
                              ],
                          )
                        ],
                      ),
                      Container(
                        alignment: Alignment.centerRight,
                        width: ScreenSpace.width(context) * 0.08,

                        child:  IconButton(onPressed: (){
                          showWarningDialog(context
                                      .read<DesignationController>()
                                      .meetingtype[index].id);
                        }, icon: Icon(Icons.delete_forever_outlined,
                        color: Colors.red,
                        ))
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

       void showWarningDialog(int id) async{
    Get.defaultDialog(
      // contentPadding:EdgeInsets.zero,
      title: 'Are you sure want to delete',
      content: Container(
        width: ScreenSpace.width(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: ScreenSpace.width(context)*0.3,
              child: ElevatedButton(onPressed: (){
                    Get.back();
              }, child: Text('No')),
            ),
            Container(
              width: ScreenSpace.width(context)*0.3,
              child: ElevatedButton(onPressed: (){
                Get.back();
                context.read<DesignationController>().deleteDesign("DeleteMeetingType?id=$id");
              }, child: Text('Yes')),
            )
          ],
        ),
      )
    );
  }
}