// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/Paymentcontroller.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:clubapp/Widgets/NewAppBar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentScreen extends StatefulWidget {
  PaymentScreen(
      {super.key, required this.titles, required this.payment, this.FPId,
      this.islogin, this.LoginmemberId});

  final String titles;
  PaymentModel payment;
  int? FPId;
  bool? islogin;
  int? LoginmemberId;
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PaymentContoler>().restall(widget.payment);
    });
  }

//    @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if(state == AppLifecycleState.resumed)
//     {
//       if(context.read<PaymentContoler>().intentcalled == true){
//          context.read<PaymentContoler>().GetResponceapi(context,FPid: widget.FPId );
//        }
//     }
//  /// when user opens app again you can launch url if not already launched.
//        log("data: comes: didChangeAppLifecycleState: ${context.read<PaymentContoler>().intentcalled}");
//   }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      
      // context.read<PaymentContoler>(). intentcalled = false;
       if (mounted){
        if (context.read<PaymentContoler>().intentcalled == true) {
        context.read<PaymentContoler>().GetResponceapi(context, FPid: widget.FPId,Login: widget.islogin);
     }
      }
    }

  //  if (state == AppLifecycleState.paused){
  //   context.read<PaymentContoler>().intentcalled = true;
  //  }

   // intentcalled = true;
    /// 
    /// when user opens app again you can launch url if not already launched.
    log("data: comes: didChangeAppLifecycleState");
  }

  //   @override
  // void didUpdateWidget(covariant PaymentScreen oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   log("data: comes");
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(widget.titles, theme, context),
        body: context.watch<PaymentContoler>().upiLink.isEmpty 
         ? Center(
                child: CircularProgressIndicator(),
              )
            : Stack(
              children: [
                Container(
                        width: ScreenSpace.width(context),
                        height: ScreenSpace.bodyheight(context),
                        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Confrim Payment",
                              style: theme.textTheme.titleLarge,
                            ),

                            SizedBox(
                              height: 20,
                            ),

                            //

                            Container(
                              // margin: EdgeInsets.all(margin),
                              padding: const EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                  borderRadius:
                                      const BorderRadius.all(Radius.circular(8.0)),
                                  color: theme.cardColor,
                                  boxShadow: [
                                    BoxShadow(blurRadius: 5, color: Colors.grey)
                                  ]),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Container(
                                    width: ScreenSpace.width(context),
                                    child: Text(
                                      '${widget.payment.title}',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                  ),
                                  const SizedBox(height: 20.0),
                                  Container(
                                    width: ScreenSpace.width(context),
                                    child: Text(
                                      '${widget.payment.reference}',
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(color: Colors.grey),
                                    ),
                                  ),
                                  const SizedBox(height: 20.0),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: ScreenSpace.width(context) * 0.2,
                                        child: Text('Total: ',
                                            style: theme.textTheme.titleLarge),
                                      ),
                                      Container(
                                        alignment: Alignment.centerRight,
                                        width: ScreenSpace.width(context) * 0.6,
                                        child: Text('${widget.payment.amount}',
                                            style: theme.textTheme.titleLarge),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // SizedBox(
                            //   height: 20,
                            // ),

                            // InkWell(
                            //   onTap: (){
                            //     context.read<PaymentContoler>().paymentMode("1".toString());
                            //   },
                            //   child: Container(
                            //     padding: const EdgeInsets.all(10.0),
                            //     decoration: BoxDecoration(
                            //         borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                            //         color: theme.cardColor,
                            //         boxShadow: [BoxShadow(blurRadius: 5, color: Colors.grey)]),

                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //       children: [
                            //         Container(
                            //           width: ScreenSpace.width(context)*0.7,
                            //           child: Row(
                            //             children: [
                            //               Container(
                            //                 width: ScreenSpace.width(context)*0.1,
                            //                 height: ScreenSpace.bodyheight(context)*0.04,
                            //                 child: Image.asset('assets/netpay.png'),
                            //               ),
                            //          SizedBox( width: 6 ),
                            //               Container(
                            //                 child: Text(
                            //                   'ICIC Payment',
                            //                   style: theme.textTheme.titleMedium,
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //         Container(
                            //           width: ScreenSpace.width(context)*0.1,
                            //           child: Radio(
                            //             value:  "1",
                            //             groupValue:  context.watch<PaymentContoler>().paymentModeUPI,
                            //             onChanged: (value){
                            //           context.read<PaymentContoler>().paymentMode(value.toString());
                            //             } ,)
                            //         ),
                            //         const SizedBox(height: 20.0),
                            //       ],
                            //     ),
                            //   ),
                            // ),

                            SizedBox(
                              height: 20,
                            ),

                            //

                            InkWell(
                              onTap: (){
                               context.read<PaymentContoler>().captureWidget();
                              },
                              child: Container(
                                alignment: Alignment.center,
                                width: ScreenSpace.width(context),
                                height: ScreenSpace.bodyheight(context) * 0.3,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        const BorderRadius.all(Radius.circular(8.0)),
                                    color: theme.cardColor,
                                    boxShadow: [
                                      BoxShadow(blurRadius: 5, color: Colors.grey)
                                    ]),
                                child: RepaintBoundary(
                                                           key: context.read<PaymentContoler>().globalKey,
                                  child: QrImageView(
                                    data: context.read<PaymentContoler>().upiLink,
                                    version: QrVersions.auto,
                                    // size: 200.0,
                                  ),
                                ),
                              ),
                            ),
                            // SizedBox(
                            //   height: 20,
                            // ),
                            // InkWell(
                            //   onTap: () {
                            //     context.read<PaymentContoler>().paymentMode("2".toString());
                            //   },
                            //   child: Container(
                            //     padding: const EdgeInsets.all(10.0),
                            //     decoration: BoxDecoration(
                            //         borderRadius:
                            //             const BorderRadius.all(Radius.circular(8.0)),
                            //         color: theme.cardColor,
                            //         boxShadow: [
                            //           BoxShadow(blurRadius: 5, color: Colors.grey)
                            //         ]),
                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //       children: [
                            //         Container(
                            //           width: ScreenSpace.width(context) * 0.7,
                            //           child: Row(
                            //             children: [
                            //               Container(
                            //                 width: ScreenSpace.width(context) * 0.1,
                            //                 height: ScreenSpace.bodyheight(context) * 0.05,
                            //                 child: Image.asset('assets/upi.png'),
                            //               ),
                            //               SizedBox(width: 6),
                            //               Container(
                            //                 child: Text(
                            //                   Platform.isIOS ? 'Google Pay' : 'UPI',
                            //                   style: theme.textTheme.titleMedium,
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //         Container(
                            //           width: ScreenSpace.width(context) * 0.1,
                            //           child: Radio(
                            //             value: "2",
                            //             groupValue:
                            //                 context.watch<PaymentContoler>().paymentModeUPI,
                            //             onChanged: (value) {
                            //               context
                            //                   .read<PaymentContoler>()
                            //                   .paymentMode(value.toString());
                            //             },
                            //           ),
                            //         ),
                            //         const SizedBox(height: 20.0),
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            SizedBox(height: 20),
                            CustomBtn(
                              label: 'Proceed to Pay',
                              onTap: () {
                                // context.read<PaymentContoler>().GetResponceapi();
                                context.read<PaymentContoler>().payment();
                              },
                              isclicked: false,
                            )
                          ],
                        ),
                      ),

               Visibility(
                visible:context.watch<PaymentContoler>().transApicalled,
                 child: Container(
                 width: ScreenSpace.width(context),
                 height: ScreenSpace.bodyheight(context),
                  color: Colors.white,
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Getting Responce..',
                      style:theme.textTheme.titleLarge,
                      ),
                      SizedBox(height: 20,),
                      CircularProgressIndicator(
                      strokeWidth: 8,
                  ),
                    ],
                  ),
                 ),
               )       
              ],
            ));
  }
}

// : context.watch<PaymentContoler>().upiLink.isNotEmpty &&
//                     context.watch<PaymentContoler>().intentcalled == false
//                 ? Container(
//                     width: ScreenSpace.width(context),
//                     height: ScreenSpace.bodyheight(context),
//                     alignment: Alignment.center,
//                     color: Colors.red,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                             width: ScreenSpace.width(context),
//                             height: ScreenSpace.bodyheight(context) * 0.5,
//                             color: Colors.blue,
//                             child: Column(
//                               children: [
//                                 Text("Getting responce",
//                                 style: theme.textTheme.titleLarge,
//                                 ),
                                
//                               ],
//                             )),
//                       ],
//                     ),
//                   )
//                 :
