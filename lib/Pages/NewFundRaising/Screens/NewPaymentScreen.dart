// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, use_key_in_widget_constructors, library_private_types_in_public_api

import 'dart:developer';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:flutter/material.dart';
// import 'package:upi_payment_flutter/upi_payment_flutter.dart';


class UpiPaymentExampleHomePage extends StatefulWidget {
  @override
  _UpiPaymentExampleHomePageState createState() =>
      _UpiPaymentExampleHomePageState();
}

class _UpiPaymentExampleHomePageState extends State<UpiPaymentExampleHomePage> {
  //final upiPaymentHandler = UpiPaymentHandler();
  // Future<void> _initiateTransaction() async {
  //   try {
  //     bool success = await upiPaymentHandler.initiateTransaction(
  //       payeeVpa: 'anbulenin1@okcici',
  //       payeeName: 'LeninAnbu',
  //       transactionRefId: 'TXN123456',
  //       transactionNote: 'Test transaction',
  //       amount: 10.0,
  //     );
  //     if (success) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Transaction initiated successfully!')),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Transaction initiation failed.')),
  //       );
  //     }
  //   } on PlatformException catch (e) {
  //     print(e.toString());
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Error: ${e.message}')),
  //     );
  //   }
  // }

  Config config  =  new Config();
  upenUpi()async{
   String url = 'upi://pay?pa=pocketswallet@icici&pn=PocketsWallet&tr=EZY360041086221&am=5.00&cu=INR&orgid=400011&mc=5411&sign=MEUCIQDAs6Dz5JV305BVYuGtv044d0fT1EH1YJ1Wzum6wkay+AIgLz2HGvHbUARtHtFPHl5fdlcEI3azC7B0iMa9cwHufnw=';
   //'upi://pay?pn=bala&pa=8610659136445@paytm&am=10.00&tn=1fdfd&tr=15331758';
 var vul = Uri.parse(url);
  bool? isSuccess = await  config.launchPayment(vul);
  log("message: ${isSuccess}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UPI Payment Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Press the button below to initiate a UPI transaction:',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: upenUpi,//_initiateTransaction,
        tooltip: 'Initiate Transaction',
        child: Icon(Icons.payment),
      ),
    );
  }
}