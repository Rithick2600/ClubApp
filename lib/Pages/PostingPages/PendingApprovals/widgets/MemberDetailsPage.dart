import 'dart:io';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Controllers/CreationController/PendingAproval.dart';
import 'package:clubapp/Models/ServiceModels/GetAllMembersM.dart';
import 'package:clubapp/Widgets/Appbar.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class MemberDetailsPage extends StatefulWidget {
  const MemberDetailsPage(
      {super.key, required this.title, required this.members,
      this.btnshow,
      this.active
      });
  final String title;
  final GetAllMembers members;
  final bool? btnshow;
  final bool? active;

  @override
  State<MemberDetailsPage> createState() => _MemberDetailsPageState();
}

class _MemberDetailsPageState extends State<MemberDetailsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PendingAprovalCon>().mapMemberDetails(widget.members);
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
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Clipboard.setData(ClipboardData(
                                  text: context
                                      .read<PendingAprovalCon>()
                                      .mycontroller[16]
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
                           padding: EdgeInsets.all(10),
                          child: Icon(Icons.copy,
                          color: theme.primaryColor,
                          ),
                        ),
                      ),
                      SizedBox(width: 15,),

   InkWell(         
                        onTap: () {
                          print("object");
                        Share.share(
                          context.read<PendingAprovalCon>().mycontroller[16].text
                        );
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Icon(Icons.share,
                          color: theme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              // TextField(
              //   controller: context.read<PendingAprovalCon>().mycontroller[16],
              //   maxLines: 8,
              //   readOnly: true,
              // )

              Container(
                width: ScreenSpace.width(context),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    border: Border.all(color: theme.primaryColor, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: SelectableText(
                  context.watch<PendingAprovalCon>().mycontroller[16].text,
                ),
              ),
            SizedBox(height: 20,),
               Visibility(
                visible: widget.btnshow??false,
                 child: Column(
                   children: [
                     Container(padding: EdgeInsets.symmetric(
                               horizontal: ScreenSpace.width(context)*0.05
                              ),
                                child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                      CustomBtn(label: 'Approve', 
                      width: ScreenSpace.width(context)*0.4,
                       onTap: 
                       context.watch<PendingAprovalCon>().isclickedApprove == true ||
                       context.watch<PendingAprovalCon>().isclickedreject == true?null:
                       () {
                        context.read<PendingAprovalCon>().approveapi(widget. members.id);
                        },
                        isclicked: 
                        context.watch<PendingAprovalCon>().isclickedApprove,),
                              
                                 CustomBtn(label: 'Reject', 
                      width: ScreenSpace.width(context)*0.4,
                       onTap: 
                        context.watch<PendingAprovalCon>().isclickedApprove == true ||
                       context.watch<PendingAprovalCon>().isclickedreject == true?null:
                       () {
                        context.read<PendingAprovalCon>().rejectapi(widget. members.id);
                        },isclicked: 
                        context.watch<PendingAprovalCon>().isclickedreject,),    
                                 ],
                                ),
                              ),
            SizedBox(height: 20,),
                   ],
                 ),
               ),

             Visibility(
                visible: widget.active ??false,
                 child: Column(
                   children: [
                     Container(
                      width: ScreenSpace.width(context),
                      padding: EdgeInsets.symmetric(
                              ),
                                child: CustomBtn(label: 'Active', 
                      width: ScreenSpace.width(context)*0.4,
                       onTap: () {
                        context.read<PendingAprovalCon>().activeUser(widget. members);
                        },
                        isclicked: 
                        context.watch<PendingAprovalCon>().isactiveBtn,),
                              ),
            SizedBox(height: 20,),
                   ],
                 ),
               ),
            ],
          ),
        ),
      ),
    );
  }
}
