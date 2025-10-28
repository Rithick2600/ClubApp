// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:developer';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/padings.dart';
import 'package:clubapp/Controllers/NewRegCon.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../../Widgets/Photo_FilePage.dart';

class NewRegisterPage extends StatefulWidget {
  NewRegisterPage({super.key, required this.titles, this.members});
  final String titles;
  GetAllMembers? members;
  @override
  State<NewRegisterPage> createState() => _NewRegisterPageState();
}

class _NewRegisterPageState extends State<NewRegisterPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<NewRegCon>().init();
      if (widget.members != null) {
        context.read<NewRegCon>().mapData(widget.members!);
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          widget.titles,
          theme,
          context,
        ), //() { }
        body:  context.watch<NewRegCon>().randomApi == false?
        Center(child: CircularProgressIndicator(),)
        :
        Container(
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          padding: Paddings.padding3(context),
          child: SingleChildScrollView(
            child: Column(
              children: [
                BodyWidgetNewReg(theme: theme),
              ],
            ),
          ),
        ));
  }
}

class BodyWidgetNewReg extends StatelessWidget {
  const BodyWidgetNewReg({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<NewRegCon>().formkey,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[0],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[1],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          //       Container(
          //       padding: EdgeInsets.all(10),
          //       child: TextFormField(
          //       controller: context.read<NewRegCon>().mycontroller[2],
          //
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
          //          labelText:'MiddleName',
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
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[2],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          //  Container(
          //                 width: ScreenSpace.width(context),
          //                 padding: EdgeInsets.only(top: 1, left: 10, right: 10),
          //                 decoration: BoxDecoration(
          //                     border: Border(
          //                       bottom: BorderSide(
          //                         width: 1,
          //                         color: theme.primaryColor)
          //                     ),
          //                     //borderRadius: BorderRadius.circular(8)
          //                     ),
          //                 child: DropdownButton(
          //                   underline: SizedBox(),
          //                   hint: Text("Select Designation: ",
          //                   style: theme.textTheme.bodyMedium!.copyWith(
          //                     color: theme.primaryColor
          //                   ),
          //                   ),
          //                   value: context.read<NewRegCon>().selectedDesg,
          //                   icon: Icon(Icons.arrow_drop_down,
          //                   color: theme.primaryColor,
          //                   ),
          //                   iconSize: 30,
          //                   style:theme.textTheme.bodySmall!.copyWith(
          //                     color: theme.primaryColor
          //                   ),
          //                   isExpanded: true,
          //                   onChanged: (val) {
          //                     log("val: ${val}");
          //                      context.read<NewRegCon>().desigChoosed(val.toString());
          //                   },
          //                   items:context.read<NewRegCon>().designationid .map((e) {
          //                     return DropdownMenuItem(
          //                         value: e.value,
          //                         child: Text(e.value.toString(),
          //                         style:  theme.textTheme.bodyMedium!.copyWith(
          //                     color: theme.primaryColor
          //                   )));
          //                   }).toList(),
          //                 ),
          //               ),
            Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[4],
              //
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
        
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[3],
              inputFormatters: [
                LengthLimitingTextInputFormatter(10),
              ],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   } else if (value.length != 10) {
              //     return "Enter valid mobile number";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
           Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[6],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[18],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[7],
              //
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
              // validator: (value) {
              //   if(value!.isEmpty){
              //       return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[8],
              inputFormatters: [
                // LengthLimitingTextInputFormatter(6),
              ],
              // keyboardType: TextInputType.number,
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   } 
              //   // else if (value.length != 6) {
              //   //   return "Enter valid pincode";
              //   // }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          
          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              onTap: () {
                context.read<NewRegCon>().showDate(context, 5);
              },
              controller: context.read<NewRegCon>().mycontroller[5],
              //
              readOnly: true,
              decoration: InputDecoration(
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  border: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  labelText: 'DOB',
                  suffixIcon: Icon(
                    Icons.calendar_month_outlined,
                    color: theme.primaryColor,
                  ),
                  labelStyle: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.primaryColor)),
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
         Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[9],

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
              // validator: (value) {
              //   if(value!.isEmpty){
              //       return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
           Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[15],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),

          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[10],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
           Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[16],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
           Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[12],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
  Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[17],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
  Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[14],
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
              // validator: (value) {
              //   if (value!.isEmpty) {
              //     return "*Required";
              //   }
              //   return null;
              // },
            ),
          ),
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),

          Container(
            padding: EdgeInsets.all(10),
            child: TextFormField(
              controller: context.read<NewRegCon>().mycontroller[11],
              inputFormatters: [
                LengthLimitingTextInputFormatter(10),
              ],
              textCapitalization: TextCapitalization.characters,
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
              // validator: (value) {
                // if (value!.isEmpty) {
                //   return "*Required";
                // } else 
              //   if (value!.isNotEmpty && context.read<NewRegCon>().config.isValidPanCardNo(value) == false) {
              //     return "*Invalid pan";
              //   }
              //   return null;
              // },
            ),
          ),
         
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          // Container(
          //   margin: EdgeInsets.all(10),
          //   width: ScreenSpace.width(context),
          //   // padding: EdgeInsets.only(top: 1, left: 10, right: 10),
          //   // decoration: BoxDecoration(
          //   //     border: Border(
          //   //       bottom: BorderSide(
          //   //         width: 1,
          //   //         color: theme.primaryColor)
          //   //     ),
          //   //     //borderRadius: BorderRadius.circular(8)
          //   //     ),
          //   child: DropdownButtonFormField(
          //     // underline: SizedBox(),
          //     hint: Text(
          //       "Meeting Type: ",
          //       style: theme.textTheme.bodyMedium!
          //           .copyWith(color: theme.primaryColor),
          //     ),
          //     value: context.read<NewRegCon>().selectedMeeting,
          //     icon: Icon(
          //       Icons.arrow_drop_down,
          //       color: theme.primaryColor,
          //     ),

          //     decoration: InputDecoration(
          //         focusedBorder: UnderlineInputBorder(
          //             borderSide: BorderSide(color: theme.primaryColor)),
          //         enabledBorder: UnderlineInputBorder(
          //             borderSide: BorderSide(color: theme.primaryColor)),
          //         border: UnderlineInputBorder(
          //             borderSide: BorderSide(color: theme.primaryColor)),
          //         labelText: 'Meeting type',
          //         labelStyle: theme.textTheme.bodyMedium
          //             ?.copyWith(color: theme.primaryColor)),
          //     validator: (value) => value == null ? '*Required' : null,
          //     iconSize: 30,
          //     // style:theme.textTheme.bodySmall!.copyWith(
          //     //   color: theme.primaryColor
          //     // ),
          //     isExpanded: true,
          //     onChanged: (val) {
          //       context.read<NewRegCon>().meetingChoosed(val.toString());
          //     },
          //     items: context.read<NewRegCon>().meetingList.map((e) {
          //       return DropdownMenuItem(
          //           value: e.value,
          //           child: Text(
          //             e.value.toString(),
          //             style: theme.textTheme.bodyMedium!
          //                 .copyWith(color: Colors.black
          //                     //theme.primaryColor
          //                     ),
          //           ));
          //     }).toList(),
          //   ),
          // ),
          // SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
          //  Container(
          //                 width: ScreenSpace.width(context),
          //                 padding: EdgeInsets.only(top: 1, left: 10, right: 10),
          //                 decoration: BoxDecoration(
          //                     border: Border(
          //                       bottom: BorderSide(
          //                         width: 1,
          //                         color: theme.primaryColor)
          //                     ),
          //                     //borderRadius: BorderRadius.circular(8)
          //                     ),
          //                 child: TextFormField(
          //         controller: context.read<NewRegCon>().mycontroller[14],
          //         readOnly: true,
          //          decoration: InputDecoration(
          //        focusedBorder: UnderlineInputBorder(
          //          borderSide: BorderSide(color: theme.primaryColor)
          //        ),
          //        enabledBorder: UnderlineInputBorder(
          //          borderSide: BorderSide(color: theme.primaryColor)
          //        ),
          //        border: UnderlineInputBorder(
          //          borderSide: BorderSide(color: theme.primaryColor)
          //        ),
          //        labelText:'Proposedby ID',
          //        labelStyle:theme.textTheme.bodyMedium?.
          //        copyWith(
          //         color: theme.primaryColor
          //        ),
          //          ),
          //       validator: (value) {
          //         if(value!.isEmpty){
          //             return "*Required";
          //         }
          //         return null;
          //       })),
          //    SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
         
         context.read<NewRegCon>().image != null ?SizedBox():
          Container(
                  padding: EdgeInsets.all(10),
                  child: TextFormField(
                    onTap: () {
                      context.read<NewRegCon>().pickImage();
                    },
                    controller: context.read<NewRegCon>().mycontroller[13],
                    readOnly: true,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        labelText: 'ProfilePic Url',
                        labelStyle: theme.textTheme.bodyMedium
                            ?.copyWith(color: theme.primaryColor),
                        suffixIcon: Icon(
                          Icons.photo_camera_back,
                          color: theme.primaryColor,
                        )),
                    // validator: (value) {
                    //   if (value!.isEmpty) {
                    //     return "*Required";
                    //   }
                    //   return null;
                    // },
                  ),
                ),
           
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
context.read<NewRegCon>().panimage != null ?SizedBox():
            Container(
                  padding: EdgeInsets.all(10),
                  child: TextFormField(
                    onTap: () {
                      context.read<NewRegCon>().pickImage2();
                    },
                    controller: context.read<NewRegCon>().mycontroller[19],
                    readOnly: true,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor)),
                        labelText: 'Pan pic',
                        labelStyle: theme.textTheme.bodyMedium
                            ?.copyWith(color: theme.primaryColor),
                        suffixIcon: Icon(
                          Icons.photo_camera_back,
                          color: theme.primaryColor,
                        )),
                    // validator: (value) {
                    //   if (value!.isEmpty) {
                    //     return "*Required";
                    //   }
                    //   return null;
                    // },
                  ),
                ),
             
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
    context.read<NewRegCon>().image 
    != null ||
   context.read<NewRegCon>().panimage != null ?
          Container(
                  width: ScreenSpace.width(context),
                  height: ScreenSpace.bodyheight(context) * 0.15,
                  // padding: EdgeInsets.all(10),
                  // alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Stack(
                        children: [
                              context.read<NewRegCon>().image == null ?
                              SizedBox()
                              :
                          InkWell(
                              onTap: () {
                                Get.to(() => PhotofilePage(
                                    context.read<NewRegCon>().image!, []));
                              },
                              child: 
                              Image.file(
                                context.read<NewRegCon>().image!,
                                
                                 fit:BoxFit.cover,
                                  width: ScreenSpace.width(context)*0.3 ,
                                  height: ScreenSpace.bodyheight(context)*0.15)),
                          Positioned(
                              top: 10,
                              left: ScreenSpace.width(context)*0.2,
                              child: InkWell(
                                  onTap: () {
                                    log("message");
                                    context.read<NewRegCon>().closeimage();
                                  },
                                  child: Icon(
                                    Icons.remove_circle,
                                    color: Colors.red,
                                    size: ScreenSpace.bodyheight(context) * 0.035,
                                  )))
                        ],
                      ),
                    SizedBox(width: ScreenSpace.width(context)*0.04,),
                      Stack(
                    children: [
                       context.read<NewRegCon>().panimage == null ?
                              SizedBox()
                              :
                      InkWell(
                          onTap: () {
                            Get.to(() => PhotofilePage(
                                context.read<NewRegCon>().panimage!, []));
                          },
                          child:
                           Image.file(
                            context.read<NewRegCon>().panimage!,
                            
                             fit:BoxFit.cover,
                              width: ScreenSpace.width(context)*0.3 ,
                              height: ScreenSpace.bodyheight(context)*0.15)),
                      Positioned(
                          top: 10,
                          left: ScreenSpace.width(context)*0.2,
                          child: InkWell(
                              onTap: () {
                                log("message");
                                context.read<NewRegCon>().closeimage2();
                              },
                              child: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: ScreenSpace.bodyheight(context) * 0.035,
                              )))
                    ],
                  )
                    ],
                  )):SizedBox(),
          // context.read<NewRegCon>().editpage == false?
          // CustomBtn(
          //   label: 'Add',
          //   onTap: () {
          //     context.read<NewRegCon>().validateLogin();
          //   },
          //   isclicked: context.watch<NewRegCon>().isclicked,
          // ):
          SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),

          CustomBtn(
            label: 'Update',
            onTap: () {
              context.read<NewRegCon>().editpostValues(
                context.read<NewRegCon>().selectedMemberEdit!
              );
            },
            isclicked: context.watch<NewRegCon>().isclicked,
          ),

          SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
        ],
      ),
    );
  }
}
