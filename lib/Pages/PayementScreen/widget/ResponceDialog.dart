// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Controllers/FundPCont.dart';
import 'package:clubapp/Controllers/Paymentcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Constant/ScreenSpace.dart';

class ResponceDialog extends StatefulWidget {
   ResponceDialog({Key? key, 
    this.Fid
   }) : super(key: key);

   int? Fid;
  @override
  State<ResponceDialog> createState() => _ResponceDialogState();
  
}

class _ResponceDialogState extends State<ResponceDialog> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
   //  context.read<PaymentContoler>().GetResponceapi2(context,FPid: widget.Fid);
  });
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: AlertDialog(
        insetPadding: EdgeInsets.all(08),
        contentPadding: EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: 
        //  context.watch<PaymentContoler>().dialogResponce .isEmpty?
       // context.watch<PaymentContoler>().intentcalled == true?
        // loadingDialog(context):
       displayMsgDialog(context)
      ),
    );

    
  }

   Future<bool> onbackpress() {
    return Future.value(false);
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
            Text("Transaction Status",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.black
            ),
            ),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.02,),
            Text(''
              // context.watch<PaymentContoler>().dialogResponce
             // widget.Msg
            ),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.02,),
            ElevatedButton(onPressed: (){
              // if(context.read<PaymentContoler>().dialogResponce.toLowerCase().contains("suc") && widget.Fid != null){
              //   context.read<FunRsPCont>().postAmount(widget.Fid!);
              // }else {
              //    Get.offAllNamed(RoutesName.dashboard);
              // }
               

            }, child: Text('Close'))

          ],
        ));
  }

}