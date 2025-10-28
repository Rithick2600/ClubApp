// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';
import '../../../Controllers/FundPCont.dart';

class AmountDialog extends StatefulWidget {
   AmountDialog({Key? key, 
   required this.titlel
   ,required this.id}) : super(key: key);
  @override
  State<AmountDialog> createState() => _AmountDialogState();
  int id;
  String titlel;
}

class _AmountDialogState extends State<AmountDialog> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  context.read<FunRsPCont>().isPaidSuccess =false;
  context.read<FunRsPCont>(). mycontroller[0].clear();
  context.read<FunRsPCont>(). mycontroller[2].clear();

  });
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      insetPadding: EdgeInsets.all(08),
      contentPadding: EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: 
      (context.watch<FunRsPCont>().isdialogLoad == true &&
     context.watch<FunRsPCont>().amtapiMsg =='')?
      loadingDialog(context):
      (context.watch<FunRsPCont>().isdialogLoad == false &&
     context.watch<FunRsPCont>().amtapiMsg !='')?
     displayMsgDialog(context)
     :
      displayDialog(context)
    );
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
          //.crossAxisAlignment: CrossAxisAlignment.center,
         // mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment:MainAxisAlignment.spaceBetween,
          children: [
            Text("Alert",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.black
            ),
            ),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.02,),
            Text(
              context.read<FunRsPCont>().amtapiMsg
            ),
            Container(),
            Container()
          ],
        ));
  }

  Container displayDialog(BuildContext context,) {
    final theme = Theme.of(context);
    return Container(
      width: ScreenSpace.width(context),
        padding: EdgeInsets.all(10),
      child: Container(
        width: ScreenSpace.width(context),
        child: Form(
          key: context.read<FunRsPCont>().formkeyDialog,
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                controller: context.read<FunRsPCont>(). mycontroller[0],
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    border: UnderlineInputBorder(
                        borderSide: BorderSide(color: theme.primaryColor)),
                    labelText: 'Amount',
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
              child: TextFormField(
                controller:  context.read<FunRsPCont>().mycontroller[2],
                maxLines: 4,
                decoration: InputDecoration(
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  border: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.primaryColor)),
                  labelText: 'Remarks',
                  labelStyle: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.primaryColor),
                  alignLabelWithHint: true,
                )
              ),
            ),
            SizedBox(height: ScreenSpace.bodyheight(context) * 0.02),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: ScreenSpace.width(context) * 0.35,
                        child: ElevatedButton(
                            onPressed: (){
                              Get.back();
                              context.read<FunRsPCont>().gotoPaymentPage(widget.id,widget.titlel);
                          //  context.read<FunRsPCont>().postAmount(widget.id);
                            },
                            child: Text(
                              'Donate',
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
                  )
          ],
              ),
        )
      )
    );
  }
}


 //    DonationsWidget(
    //   theme: theme, 
    //  // widget: widget,
    //   formKey: context.read<FunRsPCont>().formkeyDialog, 
    //   mycontroller:context.read<FunRsPCont>().mycontroller,
    //   onPressed: context.read<FunRsPCont>().postAmount(widget.id),
    //   ),

     //  Container(
          //             padding: EdgeInsets.all(10),
          //             child: TextFormField(
          //            controller: context.read<FunRsPCont>().mycontroller[1],
          //              decoration: InputDecoration(
          //                focusedBorder: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                enabledBorder: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                border: UnderlineInputBorder(
          //                  borderSide: BorderSide(color: theme.primaryColor)
          //                ),
          //                labelText:'Reference No',
          //                labelStyle:theme.textTheme.bodyMedium?.
          //                copyWith(
          //                 color: theme.primaryColor
          //                )
          //              ),
          //         //       validator: (value) {
          //         //         if(value!.isEmpty){
          //         // return "*Required";
          //         //         }
          //         //         return null;
          //         //       },
          //             ),
          //           ),
          //            SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
         