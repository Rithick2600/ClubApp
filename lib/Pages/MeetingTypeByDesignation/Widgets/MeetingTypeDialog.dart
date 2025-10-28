import 'package:clubapp/Controllers/MeetingTypeDesignation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../Constant/ScreenSpace.dart';

class MeetingDialog extends StatefulWidget {
   MeetingDialog({super.key, required this.data, required this.index});
  List<MeetingSelection> data;
  int index;
  @override
  State<MeetingDialog> createState() => _MeetingDialogState();
}

class _MeetingDialogState extends State<MeetingDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.all(08),
      contentPadding: EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content:
      displayDialog(context)
    );
  }


    Container displayDialog(BuildContext context,) {
    final theme = Theme.of(context);
    return Container(
      width: ScreenSpace.width(context),
      height: ScreenSpace.bodyheight(context)*0.6,
        padding: EdgeInsets.symmetric(
         vertical: 20,horizontal: 30),
      child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(),
              Text("Meeting Types",
              style: theme.textTheme.titleLarge,
              ),
              InkWell(
                onTap: (){
                  Get.back();
                },
                child: Icon(Icons.close,color: Colors.red,))
            ],
          ),
        ),
        SizedBox(height: 20,),
       Expanded(
         child: ListView.builder(
          itemCount: widget.data.length,
           itemBuilder: (context,index) {
             return Row(
                          children: <Widget>[
                         
                            Container(
                              width: ScreenSpace.width(context)*0.65,
                              child: Text(
                                '${ widget.data[index].meetingName}',
                                style: TextStyle(fontSize: 17.0),
                              ),
                            ),
                            Checkbox(
                              value: widget.data[index].selection==0?false:true,
                              onChanged: ( value) {
                                setState(() {
                                  widget.data[index].selection = value== true?1:0;
                                });
                              },
                            ), //Checkbox
                          ], //<Widget>[]
                        );
           }
         ),
       ),

       ElevatedButton(onPressed: (){
        context.read<MeetingTypeDesignation>().choosedMeetingType(widget.index, widget.data);
       }, child: Text("Done"))
      ],
          )
    );
  }
}

class MeetingSelection {
  String meetingName;
  int selection;

  MeetingSelection({
    required this.meetingName,
    required this.selection
  });
}