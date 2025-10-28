
// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Controllers/CreationController/PendingAproval.dart';
import '../../../../Widgets/Appbar.dart';
import '../../../../Widgets/CustomBtn.dart';

class BodyWidgetProfileDetails extends StatelessWidget {
   BodyWidgetProfileDetails({
    super.key,
    required this.theme,
    required this.titles,
    required this.urlImg,
    required this.regno,
    this.isrejectScrn
  });

  final ThemeData theme;
  final String titles;
 final String urlImg;
 final int regno;
 final  bool? isrejectScrn;
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
       backgroundColor: Colors.grey[200],
      appBar: appbar(titles,theme, context, ),
      body: Container(
        width: ScreenSpace.width(context),
       // height: ScreenSpace.width(context),
       padding: EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _centeredUserAvatarWithEditButton(context),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[0],
                 
                 readOnly: true,
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'RegNo',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
            Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[1],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                    borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'First Name',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
              //   Container(
              //   padding: EdgeInsets.all(10),
              //   child: TextFormField(
              //   controller: context.read<PendingAprovalCon>().mycontroller[2],
              //   readOnly: true,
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
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[2],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Last Name',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                 Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[3],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Designation',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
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
            //                     value: context.read<PendingAprovalCon>().selectedDesg,
            //                     icon: Icon(Icons.arrow_drop_down,
            //                     color: theme.primaryColor,
            //                     ),
            //                     iconSize: 30,
            //                     style:theme.textTheme.bodySmall!.copyWith(
            //                       color: theme.primaryColor
            //                     ),
            //                     isExpanded: true,
            //                     onChanged: (val) {
            //                        context.read<PendingAprovalCon>().desigChoosed(val.toString());
            //                     },
            //                     items:context.read<PendingAprovalCon>().designationid .map((e) {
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
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[4],
                readOnly: true,
                 keyboardType:TextInputType.number,
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Mobile No',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[5],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Email',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[6],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'DOB',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[7],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Address',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[8],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Area',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
            Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[9],
                readOnly: true,
                 keyboardType:TextInputType.number,
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Pincode',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[10],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Blood Group',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
              Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[11],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Profession',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
            Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[12],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Pan',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
           Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[13],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Spouce Name',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
                        return "*Required";
                    }
                    return null;
                  },
                ),
              ),
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                 Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[14],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Meeting type',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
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
            //                     hint: Text("Meeting Type: ",
            //                     style: theme.textTheme.bodyMedium!.copyWith(
            //                       color: theme.primaryColor
            //                     ),
            //                     ),
            //                     value: context.read<PendingAprovalCon>().selectedMeeting,
            //                     icon: Icon(Icons.arrow_drop_down,
            //                     color: theme.primaryColor,
            //                     ),
            //                     iconSize: 30,
            //                     style:theme.textTheme.bodySmall!.copyWith(
            //                       color: theme.primaryColor
            //                     ),
            //                     isExpanded: true,
            //                     onChanged: (val) {
            //                        context.read<PendingAprovalCon>().meetingChoosed(val.toString());
            //                     },
            //                     items:context.read<PendingAprovalCon>().meetingList .map((e) {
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
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
                 Container(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                controller: context.read<PendingAprovalCon>().mycontroller[15],
                readOnly: true,
                 
                 decoration: InputDecoration(
                   focusedBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   enabledBorder: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   border: UnderlineInputBorder(
                     borderSide: BorderSide(color: theme.primaryColor)
                   ),
                   labelText:'Introduced by',
                   labelStyle:theme.textTheme.bodyMedium?.
                   copyWith(
                    color: theme.primaryColor
                   )
                 ),
                  validator: (value) {
                    if(value!.isEmpty){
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
            //                     hint: Text("Select ProposedBy ID: ",
            //                     style: theme.textTheme.bodyMedium!.copyWith(
            //                       color: theme.primaryColor
            //                     ),
            //                     ),
            //                     value: context.read<PendingAprovalCon>().selectedProposedByID,
            //                     icon: Icon(Icons.arrow_drop_down,
            //                     color: theme.primaryColor,
            //                     ),
            //                     iconSize: 30,
            //                     style:theme.textTheme.bodySmall!.copyWith(
            //                       color: theme.primaryColor
            //                     ),
            //                     isExpanded: true,
            //                     onChanged: (val) {
            //                        context.read<PendingAprovalCon>().propoasedbyChoosed(val.toString());
            //                     },
            //                     items:context.read<PendingAprovalCon>().prposedByIdList .map((e) {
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
           SizedBox(height: ScreenSpace.bodyheight(context)*0.01),   
isrejectScrn == true?
SizedBox()
:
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
                  context.read<PendingAprovalCon>().approveapi(regno);
                  },
                  isclicked: 
                  context.watch<PendingAprovalCon>().isclickedApprove,),
           
              CustomBtn(label: 'Reject', 
                width: ScreenSpace.width(context)*0.4,
                 onTap: 
                  context.watch<PendingAprovalCon>().isclickedApprove == true ||
                 context.watch<PendingAprovalCon>().isclickedreject == true?null:
                 () {
                  context.read<PendingAprovalCon>().rejectapi(regno);
                  },isclicked: 
                  context.watch<PendingAprovalCon>().isclickedreject,),    
              ],
             ),
           ),

             SizedBox(height: ScreenSpace.bodyheight(context)*0.03),   
            ],
          ),
        ),
      ),
    );
  }

      Row _centeredUserAvatarWithEditButton(
      BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        Container(
                        width: ScreenSpace.width(context)*0.3,
                        height: ScreenSpace.bodyheight(context)*0.2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                        boxShadow:[
                           BoxShadow(
                      color: Colors.grey,
                      // offset:  Offset(
                      //   5.0,
                      //   5.0,
                      // ),
                      blurRadius: 10.0,
                      spreadRadius: 2.0,
                           )
                        ]
                      ),
                      child: 
                      CircleAvatar(
                      backgroundImage: NetworkImage(
                        urlImg.contains("http://192.168.0.162:1995")?
                        urlImg
                        : 
                        'https://i.redd.it/7j0wpq5rzt391.jpg'
                        )
                      //AssetImage(contact.profilePicUrl),
                      )
                    ),
        const Spacer(),
        
      ],
    );
  }
}