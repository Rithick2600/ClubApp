// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:clubapp/Pages/Members/widgets/ProfileEdit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';

class NewContactPag extends StatefulWidget {
  final GetAllMembers contact;
  final void Function() callback;
  bool? deleteOption = false;
  NewContactPag(
    this.contact, {
    required this.callback,
    Key? key,
    this.deleteOption,
  }) : super(key: key);

  @override
  State<NewContactPag> createState() => _NewContactPagState();
}

class _NewContactPagState extends State<NewContactPag> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.headlineSmall;
    final bodyMediumTextStyle = theme.textTheme.titleMedium;

    return GestureDetector(
      onTap: widget.callback,
      child: Container(
        // margin: const EdgeInsets.only(bottom:10.0),
        // padding: EdgeInsets.symmetric(
        //     vertical: ScreenSpace.bodyheight(context) * 0.01,
        //     horizontal: ScreenSpace.width(context) * 0.01),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          //color: theme.cardColor,
        ),
        child: Column(
          children: [
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                    width: ScreenSpace.width(context) * 0.6,
                   // color: theme.primaryColor.withOpacity(0.08),
                    // Colors.grey[200],
                    child: Column(
                      children: [
                        Container(
                            width: ScreenSpace.width(context) * 0.6,
                            child: Text(
                              widget.contact.firstName+" "+ widget.contact.lastName,
                              style: theme.textTheme.titleLarge?.copyWith(
                                  color: theme.primaryColor,
                                  fontWeight: FontWeight.bold),
                            )),
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                           "Designation: "+ widget.contact.designation,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                 // fontWeight: FontWeight.bold
                                ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        InkWell(
                          onTap: () {
                            Config.makePhoneCall(widget.contact.mobileNo);
                          },
                          child: Container(
                            width: ScreenSpace.width(context) * 0.6,
                            child: Text(
                             "Mobile: "+  widget.contact.mobileNo,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(
                                   // fontWeight: FontWeight.bold
                                    ),
                            ),
                          ),
                        ),
                         SizedBox(
                          height: 5,
                        ),
                        Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                          "DOB: "+  Config.getDOB(widget.contact.dob),
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                  //fontWeight: FontWeight.bold
                                  ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                           "Email: ",//+ widget.contact.email,
                           textAlign: TextAlign.left,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                //  fontWeight: FontWeight.bold
                                  ),
                          ),
                        ),

                         Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                         widget.contact.email,
                           textAlign: TextAlign.left,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                //  fontWeight: FontWeight.bold
                                  ),
                          ),
                        ),
                       
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                         "Address: " ,//  widget.contact.address,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                //  fontWeight: FontWeight.bold
                                  ),
                          ),
                        ),
                         Container(
                          width: ScreenSpace.width(context) * 0.6,
                          child: Text(
                          widget.contact.address +" "+ 
                           widget.contact.address2
                          +" "+ 
                           widget.contact.area +" "+ 
                           widget.contact.pincode,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(
                                //  fontWeight: FontWeight.bold
                                  ),
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        // Container(
                        //   width: ScreenSpace.width(context) * 0.6,
                        //   child: Text(
                        //     widget.contact.pincode,
                        //     style: theme.textTheme.titleMedium
                        //         ?.copyWith(
                        //          // fontWeight: FontWeight.bold
                        //           ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        alignment: Alignment.topCenter,
                        width: ScreenSpace.width(context) * 0.245,
                       // color: theme.primaryColor.withOpacity(0.08),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            widget.contact.profilePicUrl.contains("http")
                                ? InkWell(
                                  onTap: (){
                                    Get.to(()=> ProfileEdit( memberID: widget.contact.id, initialImage: widget.contact.profilePicUrl))!.then((value) {
                                      if( context.watch<MembersCon>().profilePicchanged == true){
                                       context.read<MembersCon>().init();

                                      }
                                    });
                                  },
                                  child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: CircleAvatar(
                                          radius:
                                              ScreenSpace.bodyheight(context) * 0.04,
                                          backgroundImage: NetworkImage(
                                              widget.contact.profilePicUrl)),
                                    ),
                                )
                                : Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey[200]),
                                    padding: EdgeInsets.all(10),
                                    child: Center(
                                      child: Icon(
                                        Icons.account_box_rounded,
                                        color: theme.primaryColor,
                                        size:ScreenSpace.bodyheight(context) * 0.06,
                                      ),
                                    )),
                                // UserDetails.designationId == 6?
                                //     Container(
                                //       padding: EdgeInsets.all(8),
                                //       child: IconButton(
                                //         onPressed: (){
                                            
                                //       }, icon: Icon(
                                //         Icons.delete,
                                //         size: ScreenSpace.width(context)*0.08,
                                //         color: Colors.red,)),
                                //     ):Container(),
                                    
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
                          Divider(thickness: 2,),
         
            SizedBox(
              height: 5,
            )
          ],
        ),
      ),
    );
  }

}
