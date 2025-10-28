// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'package:clubapp/Controllers/Logincontroller.dart';
import 'package:clubapp/Widgets/DonationsWidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';

class LoginAmtWidget extends StatefulWidget {
   LoginAmtWidget({Key? key, required this.amont, }) : super(key: key);
   double? amont;
  @override
  State<LoginAmtWidget> createState() => _LoginAmtWidgetState();
}

class _LoginAmtWidgetState extends State<LoginAmtWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if(widget.amont != null){
             context.read<LoginCon>().paymntCnt[0].text = widget.amont!.toStringAsFixed(2);
      }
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
      (context.watch<LoginCon>().isdialogLoad == true &&
     context.watch<LoginCon>().amtapiMsg =='')?
      loadingDialog(context):
      ( context.watch<LoginCon>().isdialogLoad == false &&
     context.watch<LoginCon>().amtapiMsg !='')?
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
              context.read<LoginCon>().amtapiMsg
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
      child:  Form(
        key: context.read<LoginCon>().formkeyDialog,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Pay Membership amount',
            style: theme.textTheme.headlineSmall,
            ),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
             Container(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                controller: context.read<LoginCon>().paymntCnt[0],
                keyboardType: TextInputType.number,
                readOnly: true,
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
                controller: context.read<LoginCon>().paymntCnt[2],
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
                ),
                //       validator: (value) {
                //         if(value!.isEmpty){
                // return "*Required";
                //         }
                //         return null;
                //       },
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
                              Navigator.pop(context);
                            context.read<LoginCon>().gotoPaymentPage(); 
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
      ),
    );
  }
 
}


