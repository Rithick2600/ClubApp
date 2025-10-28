
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/NewRegCon.dart';
import '../../../Models/ServiceModels/GetAllMembersM.dart';

class BodyWidgetProfile extends StatelessWidget {
  const BodyWidgetProfile({
    super.key,
    required this.theme,
    required this.contact
  });

  final ThemeData theme;
final GetAllMembers  contact;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<NewRegCon>().mycontroller[0],
           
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
          controller: context.read<NewRegCon>().mycontroller[1],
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
        //   controller: context.read<NewRegCon>().mycontroller[2],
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
          controller: context.read<NewRegCon>().mycontroller[2],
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
          controller: context.read<NewRegCon>().mycontroller[3],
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
//                     value: context.read<NewRegCon>().selectedDesg,
//                     icon: Icon(Icons.arrow_drop_down,
//                     color: theme.primaryColor,
//                     ),
//                     iconSize: 30,
//                     style:theme.textTheme.bodySmall!.copyWith(
//                       color: theme.primaryColor
//                     ),
//                     isExpanded: true,
//                     onChanged: (val) {
//                        context.read<NewRegCon>().desigChoosed(val.toString());
//                     },
//                     items:context.read<NewRegCon>().designationid .map((e) {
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
          controller: context.read<NewRegCon>().mycontroller[4],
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
          controller: context.read<NewRegCon>().mycontroller[5],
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
          controller: context.read<NewRegCon>().mycontroller[6],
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
          controller: context.read<NewRegCon>().mycontroller[7],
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
          controller: context.read<NewRegCon>().mycontroller[8],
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
          controller: context.read<NewRegCon>().mycontroller[9],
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
          controller: context.read<NewRegCon>().mycontroller[10],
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
          controller: context.read<NewRegCon>().mycontroller[11],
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
          controller: context.read<NewRegCon>().mycontroller[12],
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
          controller: context.read<NewRegCon>().mycontroller[13],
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
          controller: context.read<NewRegCon>().mycontroller[14],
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
//                     value: context.read<NewRegCon>().selectedMeeting,
//                     icon: Icon(Icons.arrow_drop_down,
//                     color: theme.primaryColor,
//                     ),
//                     iconSize: 30,
//                     style:theme.textTheme.bodySmall!.copyWith(
//                       color: theme.primaryColor
//                     ),
//                     isExpanded: true,
//                     onChanged: (val) {
//                        context.read<NewRegCon>().meetingChoosed(val.toString());
//                     },
//                     items:context.read<NewRegCon>().meetingList .map((e) {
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
          controller: context.read<NewRegCon>().mycontroller[15],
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
//                     value: context.read<NewRegCon>().selectedProposedByID,
//                     icon: Icon(Icons.arrow_drop_down,
//                     color: theme.primaryColor,
//                     ),
//                     iconSize: 30,
//                     style:theme.textTheme.bodySmall!.copyWith(
//                       color: theme.primaryColor
//                     ),
//                     isExpanded: true,
//                     onChanged: (val) {
//                        context.read<NewRegCon>().propoasedbyChoosed(val.toString());
//                     },
//                     items:context.read<NewRegCon>().prposedByIdList .map((e) {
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
      ],
    );
  }
}