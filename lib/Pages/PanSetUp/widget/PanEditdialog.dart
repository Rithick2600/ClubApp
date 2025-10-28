// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';
import '../../../Controllers/PanController.dart';

class PanEditDialog extends StatefulWidget {
  PanEditDialog({Key? key, required this.id}) : super(key: key);
  @override
  State<PanEditDialog> createState() => _PanEditDialogState();
  int id;
}

class _PanEditDialogState extends State<PanEditDialog> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PanController>().maptoTextField(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
        insetPadding: EdgeInsets.all(08),
        contentPadding: EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: (context.watch<PanController>().isdialogLoad == true &&
                context.watch<PanController>().errorMsg == '')
            ? loadingDialog(context)
            : (context.watch<PanController>().isdialogLoad == false &&
                    context.watch<PanController>().errorMsg != '')
                ? displayMsgDialog(context)
                : displayDialog(context));
  }

  Container loadingDialog(BuildContext context) {
    return Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.4,
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
            ],
          ),
        ));
  }

  Container displayMsgDialog(BuildContext context) {
    return Container(
        width: ScreenSpace.width(context),
        height: ScreenSpace.bodyheight(context) * 0.2,
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Alert",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(color: Colors.black),
            ),
            SizedBox(
              height: ScreenSpace.bodyheight(context) * 0.02,
            ),
            Text(context.read<PanController>().errorMsg),
            Container(),
            Container()
          ],
        ));
  }

  Container displayDialog(
    BuildContext context,
  ) {
    final theme = Theme.of(context);
    return Container(
      width: ScreenSpace.width(context),
      //  height: ScreenSpace.bodyheight(context) * 0.4,
      padding: EdgeInsets.all(10),
      child: Form(
        key: context.read<PanController>().formkey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                readOnly: true,
                controller: context.read<PanController>().mycontroller[0],
                decoration: InputDecoration(
                    focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    border: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    labelText: 'Member Name',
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
               padding: EdgeInsets.all(10),
              width: ScreenSpace.width(context),
              child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Container(
                    width: ScreenSpace.width(context)*0.4,
                    child: Row(
                          children: <Widget>[
                            Container(
                              child: Text(
                                'Aadhaar',
                                style: TextStyle(fontSize: 17.0),
                              ),
                            ),
                           Radio(
                          value:  "1",
                          groupValue: context.read<PanController>().paymentModeUPI,
                          onChanged: (value){
                         context.read<PanController>().paymentMode(value!,widget.id);
                          } ,) 
                          ], //<Widget>[]
                        ),
                  ),
                  Container(
                    width: ScreenSpace.width(context)*0.4,

                    child: Row(
                          children: <Widget>[
                         
                            Container(
                              child: Text(
                                'Pan',
                                style: TextStyle(fontSize: 17.0),
                              ),
                            ),
                            Radio(
                          value:  "2",
                         groupValue: context.read<PanController>().paymentModeUPI,
                          onChanged: (value){
                         context.read<PanController>().paymentMode(value!,widget.id);
                          },) 
                          ],
                        ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                controller: context.read<PanController>().mycontroller[1],
                inputFormatters: 
         context.watch<PanController>().paymentModeUPI == "2"?

                [
                  LengthLimitingTextInputFormatter(10),
                ]:[
                  LengthLimitingTextInputFormatter(12),
                ],
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                    focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    border: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    labelText:
         context.watch<PanController>().paymentModeUPI.toLowerCase() == "2"?
                    
                    'Pan':'Aadhaar',
                    labelStyle: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.primaryColor)),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "*Required";
                  }
                  if(context.read<PanController>().paymentModeUPI.toLowerCase() == "2"){
                     if (context.read<PanController>().isValidPanCardNo(value) ==
                      false) {
                    return "*Invalid Pan number";
                  }
                  return null;
                  }else{
                    if(value.length != 12){
                      return "*Enter 12 Digit no";
                    }
                    if(context.read<PanController>().isValidAdharCardNo(value) == false){
                      return "*Invalid Aadar number";
                    }
                  }
                },
              ),
            )
            // :
            // Container(
            //   padding: EdgeInsets.all(10),
            //   child: TextFormField(
            //     controller: context.read<PanController>().mycontroller[1],
            //     inputFormatters: [
            //       LengthLimitingTextInputFormatter(10),
            //     ],
            //     decoration: InputDecoration(
            //         focusedBorder: UnderlineInputBorder(
            //             borderSide: BorderSide(color: theme.primaryColor)),
            //         enabledBorder: UnderlineInputBorder(
            //             borderSide: BorderSide(color: theme.primaryColor)),
            //         border: UnderlineInputBorder(
            //             borderSide: BorderSide(color: theme.primaryColor)),
            //         labelText:"Adhar",
            //         labelStyle: theme.textTheme.bodyMedium
            //             ?.copyWith(color: theme.primaryColor)),
            //     validator: (value) {
            //       if (value!.isEmpty) {
            //         return "*Required";
            //       }
            //       // if (context.read<PanController>().isValidPanCardNo(value) ==
            //       //     false) {
            //       //   return "*Invalid Pan number";
            //       // }
            //       return null;
            //     },
            //   ),
            // )
            ,
            SizedBox(height: ScreenSpace.bodyheight(context) * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: ScreenSpace.width(context) * 0.35,
                  child: ElevatedButton(
                      onPressed: () {
                        context.read<PanController>().postPanApi(context
                            .read<PanController>()
                            .filtergetallPanDetails[widget.id]);
                      },
                      child: Text(
                        'Save',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.white),
                      )),
                ),
                Container(
                  width: ScreenSpace.width(context) * 0.35,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.white),
                      )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
