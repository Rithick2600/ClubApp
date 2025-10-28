// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Models/ServiceModels/GetAllMembersM.dart';
import 'package:clubapp/Pages/NewRegistration/screens/NewRegisterScreen.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/photo_Network_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/UserDetails.dart';
import '../../../Controllers/Members.dart';
import '../../../Widgets/NewAppBar.dart';

class BodyWidgetProfileDetails extends StatelessWidget {
  BodyWidgetProfileDetails(
      {super.key,
      required this.theme,
      required this.titles,
      required this.urlimg,
      this.memberID});
  final GetAllMembers? memberID;
  final ThemeData theme;
  final String titles;
  final String urlimg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: appbarNew(
        titles,
        theme,
        context,
      ),
      //appbar(titles, theme, context, ),
      body: Container(
        width: ScreenSpace.width(context),
        // height: ScreenSpace.width(context),
        padding: EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              _centeredUserAvatarWithEditButton(context),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[0],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'RegNo',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[1],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'First Name',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              //   Container(
              //   padding: EdgeInsets.all(10),
              //   child: TextFormField(
              //   controller: context.read<MembersCon>().mycontroller[2],
              //   readOnly:true,
              //
              //    decoration: InputDecoration(
              //      focusedBorder: UnderlineInputBorder(
              //        borderSide: BorderSide(color: theme.primaryColor)
              //      ),
              //      enabledBorder: UnderlineInputBorder(
              //        borderSide: BorderSide(color: theme.primaryColor)
              //      ),
              //      border: UnderlineInputBorder(
              //        borderSide: BorderSide(color: theme.primaryColor)
              //      ),
              //      labelText:'MiddleName',
              //      labelStyle:theme.textTheme.bodyMedium?.
              //      copyWith(
              //       color: theme.primaryColor
              //      )
              //    ),
              //     validator: (value) {
              //       if(value!.isEmpty){
              //           return "*Required";
              //       }
              //       return null;
              //     },
              //   ),
              // ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[2],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Last Name',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
               Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[5],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Email',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                  Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[4],
                  readOnly:true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Mobile No',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
             Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[7],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Address',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[20],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Address 2',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
               Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[8],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Area',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[9],
                  readOnly: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Pincode',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
             
              //  Container(
              //                   width: ScreenSpace.width(context),
              //                   padding: EdgeInsets.only(top: 1, left: 10, right: 10),
              //                   decoration: BoxDecoration(
              //                       border: Border(
              //                         bottom: BorderSide(
              //                           width: 1,
              //                           color: theme.primaryColor)
              //                       ),
              //                       //borderRadius: BorderRadius.circular(8)
              //                       ),
              //                   child: DropdownButton(
              //                     underline: SizedBox(),
              //                     hint: Text("Select Designation: ",
              //                     style: theme.textTheme.bodyMedium!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                     ),
              //                     value: context.read<MembersCon>().selectedDesg,
              //                     icon: Icon(Icons.arrow_drop_down,
              //                     color: theme.primaryColor,
              //                     ),
              //                     iconSize: 30,
              //                     style:theme.textTheme.bodySmall!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                     isExpanded: true,
              //                     onChanged: (val) {
              //                        context.read<MembersCon>().desigChoosed(val.toString());
              //                     },
              //                     items:context.read<MembersCon>().designationid .map((e) {
              //                       return DropdownMenuItem(
              //                           value: "${e}",
              //                           child: Text(e.toString(),
              //                           style:  theme.textTheme.bodyMedium!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                           ));
              //                     }).toList(),
              //                   ),
              //                 ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[6],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'DOB',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              
             
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[10],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Blood Group',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[16],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Education Qualification',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
               SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),

              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[11],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Profession',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
                Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[17],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Membership in Other Clubs',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[13],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Spouce Name',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              //        Container(
              //       padding: const EdgeInsets.all(10),
              //       child: TextFormField(
              //       controller: context.read<MembersCon>().mycontroller[14],
              //       readOnly:  true,
              //        decoration: InputDecoration(
              //          focusedBorder: UnderlineInputBorder(
              //            borderSide: BorderSide(color: theme.primaryColor)
              //          ),
              //          enabledBorder: UnderlineInputBorder(
              //            borderSide: BorderSide(color: theme.primaryColor)
              //          ),
              //          border: UnderlineInputBorder(
              //            borderSide: BorderSide(color: theme.primaryColor)
              //          ),
              //          labelText:'Meeting type',
              //          labelStyle:theme.textTheme.bodyMedium?.
              //          copyWith(
              //           color: theme.primaryColor
              //          )
              //        ),
              //         validator: (value) {
              //           if(value!.isEmpty){
              //               return "*Required";
              //           }
              //           return null;
              //         },
              //       ),
              //     ),
              //   //  Container(
              //   //                   width: ScreenSpace.width(context),
              //   //                   padding: EdgeInsets.only(top: 1, left: 10, right: 10),
              //   //                   decoration: BoxDecoration(
              //   //                       border: Border(
              //   //                         bottom: BorderSide(
              //   //                           width: 1,
              //   //                           color: theme.primaryColor)
              //   //                       ),
              //   //                       //borderRadius: BorderRadius.circular(8)
              //   //                       ),
              //   //                   child: DropdownButton(
              //   //                     underline: SizedBox(),
              //   //                     hint: Text("Meeting Type: ",
              //   //                     style: theme.textTheme.bodyMedium!.copyWith(
              //   //                       color: theme.primaryColor
              //   //                     ),
              //   //                     ),
              //   //                     value: context.read<MembersCon>().selectedMeeting,
              //   //                     icon: Icon(Icons.arrow_drop_down,
              //   //                     color: theme.primaryColor,
              //   //                     ),
              //   //                     iconSize: 30,
              //   //                     style:theme.textTheme.bodySmall!.copyWith(
              //   //                       color: theme.primaryColor
              //   //                     ),
              //   //                     isExpanded: true,
              //   //                     onChanged: (val) {
              //   //                        context.read<MembersCon>().meetingChoosed(val.toString());
              //   //                     },
              //   //                     items:context.read<MembersCon>().meetingList .map((e) {
              //   //                       return DropdownMenuItem(
              //   //                           value: "${e}",
              //   //                           child: Text(e.toString(),
              //   //                           style:  theme.textTheme.bodyMedium!.copyWith(
              //   //                       color: theme.primaryColor
              //   //                     ),
              //   //                           ));
              //   //                     }).toList(),
              //   //                   ),
              //   //                 ),
              //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),\\
                  Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[18],
                  readOnly:  true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Self Introduction',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[15],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Introduced by',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: context.read<MembersCon>().mycontroller[12],
                  readOnly: true,
                  decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: theme.primaryColor)),
                      labelText: 'Pan',
                      labelStyle: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.primaryColor)),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
              //  Container(
              //                   width: ScreenSpace.width(context),
              //                   padding: EdgeInsets.only(top: 1, left: 10, right: 10),
              //                   decoration: BoxDecoration(
              //                       border: Border(
              //                         bottom: BorderSide(
              //                           width: 1,
              //                           color: theme.primaryColor)
              //                       ),
              //                       //borderRadius: BorderRadius.circular(8)
              //                       ),
              //                   child: DropdownButton(
              //                     underline: SizedBox(),
              //                     hint: Text("Select ProposedBy ID: ",
              //                     style: theme.textTheme.bodyMedium!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                     ),
              //                     value: context.read<MembersCon>().selectedProposedByID,
              //                     icon: Icon(Icons.arrow_drop_down,
              //                     color: theme.primaryColor,
              //                     ),
              //                     iconSize: 30,
              //                     style:theme.textTheme.bodySmall!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                     isExpanded: true,
              //                     onChanged: (val) {
              //                        context.read<MembersCon>().propoasedbyChoosed(val.toString());
              //                     },
              //                     items:context.read<MembersCon>().prposedByIdList .map((e) {
              //                       return DropdownMenuItem(
              //                           value: "${e}",
              //                           child: Text(e.toString(),
              //                           style:  theme.textTheme.bodyMedium!.copyWith(
              //                       color: theme.primaryColor
              //                     ),
              //                           ));
              //                     }).toList(),
              //                   ),
              //                 ),
              
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
            context.read<MembersCon>().mycontroller[19].text.contains("http")
                  ? InkWell(
                      onTap: () {
                        Get.to(() => PhotoNetworkPage(
                            context.read<MembersCon>().mycontroller[19].text,
                            []));
                      },
                      child: Container(
                          width: ScreenSpace.bodyheight(context) * 0.3,
                          height: ScreenSpace.bodyheight(context) * 0.15,
                          decoration: BoxDecoration(
                            //  shape: BoxShape.circle,
                            color: Colors.white,
                            //    boxShadow:[
                            //      BoxShadow(
                            // color: Colors.grey,
                            // blurRadius: 10.0,
                            // spreadRadius: 2.0,
                            //      )
                            //   ],
                          ),
                          child: Image.network(
                            context.read<MembersCon>().mycontroller[19].text,
                            fit: BoxFit.cover,
                            width: ScreenSpace.width(context) * 0.3,
                            height: ScreenSpace.bodyheight(context) * 0.15,
                          )),
                    )
                  : Container(),
              SizedBox(height: ScreenSpace.bodyheight(context) * 0.03),
              UserDetails.designationId == 6
                  ? Column(
                      children: [
                        CustomBtn(
                          label: 'Update Member',
                          onTap: () {
                            Get.to(() => NewRegisterPage(
                                titles: "Edit Member", members: memberID))!.then((value) {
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
                            showWarningDialog(context, memberID!.id);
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

      // floatingActionButton:
      // UserDetails.designationId !=2 &&  UserDetails.designationId != 3?
      //   null:
      //  FloatingActionButton(onPressed: (){
      // Get.to(()=>NewRegisterPage(titles: "New Registration",
      // members: context.read<MembersCon>().selectedMember,
      // ) );
      // },
      // child: Icon(Icons.edit),
      // ),
    );
  }

  Row _centeredUserAvatarWithEditButton(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        urlimg.contains("http")
            ? InkWell(
                onTap: () {
                  Get.to(() => PhotoNetworkPage(urlimg, []));
                },
                child: Container(
                  width: ScreenSpace.bodyheight(context) * 0.3,
                  height: ScreenSpace.bodyheight(context) * 0.2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 10.0,
                        spreadRadius: 2.0,
                      )
                    ],
                  ),
                  child: CircleAvatar(backgroundImage: NetworkImage(urlimg)
                      //AssetImage(contact.profilePicUrl),
                      ),
                ),
              )
            : Container(
                width: ScreenSpace.bodyheight(context) * 0.3,
                height: ScreenSpace.bodyheight(context) * 0.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey,
                      blurRadius: 10.0,
                      spreadRadius: 2.0,
                    )
                  ],
                ),
                padding: EdgeInsets.all(10),
                child: Icon(
                  Icons.account_box_rounded,
                  color: theme.primaryColor,
                  size: ScreenSpace.bodyheight(context) * 0.1,
                )),
        // Container(
        //                 width: ScreenSpace.width(context)*0.3,
        //                 height: ScreenSpace.bodyheight(context)*0.2,
        //               decoration: BoxDecoration(
        //                 shape: BoxShape.circle,
        //                 color: Colors.red,
        //                 boxShadow:[
        //                    BoxShadow(
        //               color: Colors.grey,
        //               // offset:  Offset(
        //               //   5.0,
        //               //   5.0,
        //               // ),
        //               blurRadius: 10.0,
        //               spreadRadius: 2.0,
        //                    )
        //                 ]
        //               ),
        //               child:
        //               CircleAvatar(
        //               backgroundImage: NetworkImage(
        //                 urlimg.contains("http://192.168.0.162:1995")?
        //                 urlimg
        //                 :
        //                 'https://i.redd.it/7j0wpq5rzt391.jpg'
        //                 )
        //               //AssetImage(contact.profilePicUrl),
        //               )
        //             ),
        const Spacer(),
        //Photo
      ],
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
