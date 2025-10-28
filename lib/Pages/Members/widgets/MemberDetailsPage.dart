import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:clubapp/Models/ServiceModels/GetAllMembersM.dart';
import 'package:clubapp/Pages/NewRegistration/screens/NewRegisterScreen.dart';
import 'package:clubapp/Widgets/Appbar.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class MemberDetailsPage2 extends StatefulWidget {
  const MemberDetailsPage2(
      {super.key, required this.title, required this.members,
      this.btnshow
      });
  final String title;
  final GetAllMembers members;
  final bool? btnshow;
  @override
  State<MemberDetailsPage2> createState() => _MemberDetailsPageState();
}

class _MemberDetailsPageState extends State<MemberDetailsPage2> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MembersCon>().mapMemberDetails(widget.members);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: appbar(
        widget.title,
        theme,
        context,
      ),
      body: Container(
        padding: Paddings.padding1(context),
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Member Details",
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Clipboard.setData(ClipboardData(
                              text: context
                                  .read<MembersCon>()
                                  .mycontroller[1]
                                  .text))
                          .then((value) {
                            if(Platform.isIOS){
                              Get.snackbar("","",titleText:
                              Container(
                                padding: EdgeInsets.all(8),
                                alignment: Alignment.centerLeft,
                                child: Text('Text Copied'),
                              ),
                              padding:EdgeInsets.zero,
                              
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor:Colors.green
                        );
                            }
                        
                      });
                    },
                    child: Container(
                      child: Icon(Icons.copy,
                      color: theme.primaryColor,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: ScreenSpace.width(context),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    border: Border.all(color: theme.primaryColor, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: SelectableText(
                  context.watch<MembersCon>().mycontroller[1].text,
                ),
              ),
            SizedBox(height: 20,),

             UserDetails.designationId == 6
                  ? Column(
                      children: [
                        CustomBtn(
                          label: 'Update Member',
                          onTap: () {
                            Get.to(() => NewRegisterPage(
                                titles: "Edit Member", members: widget.members))!.then((value) {
                                  Get.back();
                                  context.read<MembersCon>().init();
                                });
                          },
                          isclicked: false,
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.02),
                        CustomBtn(
                          label: 'Delete Member',
                          onTap: () {
                            showWarningDialog(context, widget.members.id);
                          },
                          isclicked: false,
                        ),
                        SizedBox(
                            height: ScreenSpace.bodyheight(context) * 0.03),
                      ],
                    )
                  : SizedBox()
            ],
          ),
        ),
      ),
    );
  }

    void showWarningDialog(BuildContext context, int id) async {
    Get.defaultDialog(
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
                          .read<MembersCon>()
                          .deleteDesign('DeleteMembermaster/$id');
                    },
                    child: Text('Yes')),
              )
            ],
          ),
        ));
  }
}
