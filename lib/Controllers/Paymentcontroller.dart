import 'dart:developer';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Controllers/FundPCont.dart';
import 'package:clubapp/Controllers/Logincontroller.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Service/GetstatusOfPaymentApi.dart';
import 'package:clubapp/Service/UPIPostApi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

//9894222333 0
//9894216000 2
class PaymentContoler extends ChangeNotifier {
  String paymentModeUPI = '2';
  String upiLink = '';
  late Config config;
  String merchantTranId = '';
  bool intentcalled = false;
  bool transApicalled = false;

  restall(PaymentModel payment) {
    config = new Config();
    paymentModeUPI = '2';
    upiLink = '';
    merchantTranId = '';
    intentcalled = false;
    transApicalled = false;
    notifyListeners();
    callUPIApi(payment);
  }

  callUPIApi(PaymentModel payment) async {
    merchantTranId = config.getUniqueID();
    int memberID = (await HelperFunctions.getCreatedBYID())!;
    Map<String, dynamic> data = {
      "amount": "${payment.amount}",
      "merchantTranId": merchantTranId,
      "memberId": memberID,
      "FundId": payment.fundId == null || payment.fundId!.isEmpty
          ? '0'
          : int.parse(payment.fundId.toString()),
      "Type": int.parse(payment.typeId.toString())
    };

    print("Request-> " + data.toString());
    await UPIPOST.callApi(data).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.response != null &&
            value.response!.message == 'Transaction initiated') {
          upiLink = value.qrCode.toString();
          notifyListeners();
        } else if (value.response != null &&
            value.response!.message == "Invalid Request") {
          Get.defaultDialog(
                  title: "Something went wrong",
                  middleText: 'Try again after some time..!!')
              .then((value) {
            Get.back();
          });
        }
      } else {
        Get.defaultDialog(
                title: "Can't reach searver for payment",
                middleText: 'Try again after some time..!!')
            .then((value) {
          Get.back();
        });
      }
    });
  }

  paymentMode(String mode) {
    if (mode == '1') {
      paymentModeUPI = mode;
    }
    if (mode == '2') {
      paymentModeUPI = mode;
    }
    notifyListeners();
  }

  // payments

  payment() {
    log("-> " + upiLink);
    if (Platform.isIOS) {
      String url = upiLink.replaceAll("upi://", "gpay://upi/");
      // 'gpay://upi/pay?pa=pocketswallet@icici&pn=Testing&tr=15330175804633937&tn=Test%20deposit%2015330175804633937%20DH0490&am=5&cu=INR'; //&mc=621
      upenUpi(url);
    } else {
      //gpay://pay?pa=iwctrust@icici&pn=InnerWheelClub&tr=EZV2023101918443699923955&am=&cu=INR&mc=5411
      String url = upiLink;
      //.replaceAll("upi://","gpay://upi/");;
      // icic -> "upi://pay?pa=iwctrust@icici&pn=InnerWheelClub&tr=EZV2023101918301999863470&am=&cu=INR&mc=5411";
      // 'upi://pay?pa=pocketswallet@icici&pn=PocketsWallet&tr=EZY360041086221&am=5.00&cu=INR&orgid=400011&mc=5411&sign=MEUCIQDAs6Dz5JV305BVYuGtv044d0fT1EH1YJ1Wzum6wkay+AIgLz2HGvHbUARtHtFPHl5fdlcEI3azC7B0iMa9cwHufnw=';
      upenUpi(url);
    }
  }

  upenUpi(String upiURL) async {
    Config config = Config();
    var vul = Uri.parse(upiURL);
    intentcalled = true;
    config.launchPayment(vul).then((value) {
      log("message thennnnnnnnnn ");
    });
  }

  GetResponceapi(BuildContext context, {int? FPid, bool? Login}) async {
    transApicalled = true;
    intentcalled = false;
    notifyListeners();
    await GetStOfPayApi.callApi(merchantTranId).then((value) {
      transApicalled = false;
      log("Payment: ${value.rescode}");

      if (value.rescode! >= 200 && value.rescode! <= 210) {
        if (value.status != null && value.status!.isNotEmpty) {
          String statusMsg = value.status.toString().toLowerCase();
          log("Login: ${Login}");
          Get.defaultDialog(
                  title: 'Transaction Status',
                  middleText: statusMsg.contains('suc')
                      ? 'Successfully Paid..!!'
                      : "Failed try again..!!")
              .then((v) {
            if (value.status.toString().toLowerCase().contains("suc") &&
                FPid != null) {
              context.read<FunRsPCont>().postAmount(FPid);
            } else if (Login == true && Login != null) {
              if (value.status.toString().toLowerCase().contains("suc")) {
                context.read<LoginCon>().postInitialAmt();
              } else {
                Get.offAllNamed(RoutesName.splash);
              }
            } else {
              // Navigator.of(mounted).pop();
              //  Get.back();
              Get.offAllNamed(RoutesName.dashboard);
            }
          });
        }
      } else {}
    });
    notifyListeners();
  }

  //  CONVERT IMAGE
  final GlobalKey globalKey = GlobalKey();
  Future<void> captureWidget() async {
    RenderRepaintBoundary boundary =
        globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    ;

    final ui.Image image = await boundary.toImage();

    final ByteData byteData =
        (await image.toByteData(format: ui.ImageByteFormat.png))!;

    final Uint8List pngBytes = byteData.buffer.asUint8List();
    final tempDir = await getTemporaryDirectory();
    File file = await File('${tempDir.path}/qrimage.png').create();
    file.writeAsBytesSync(pngBytes);
    //  Get.to(()=>PhotofilePage(file,
    //            []));
    //return file;
  }

  //  content:Container(
  //             width: ScreenSpace.width(context),
  //             height: ScreenSpace.bodyheight(context)*0.6,
  //             child: Column(
  //               children: [
  //                 Text("TransactionsSatus",//"${value.message}",
  //                 style: context.textTheme.titleLarge,
  //                 ),
  //                 SizedBox(height: 10,),
  //                  Text("Sucess",//"${value.status!}",
  //                 style: context.textTheme.bodyLarge,
  //                 ),
  //                  SizedBox(height: 10,),
  //                // value.status!.toLowerCase().contains('suc')?
  //                 Icon(Icons.download_done_rounded,
  //                 color: Colors.green,
  //                 size: 20,
  //                 ),
  //                // :
  //               Icon(Icons.close_sharp,
  //                 color: Colors.red,
  //                 size: 20,
  //                 )
  //               ],
  //             ),
  //           )

  //  showDialog<void>(
  //                       context: context,
  //                       builder: (_) {
  //                         dialogResponce = '';
  //                         return ResponceDialog(Fid: FPid);
  //                       });
// String dialogResponce = '';
//   GetResponceapi2(BuildContext context,{int? FPid})async{
// await GetStOfPayApi.callApi(merchantTranId).then((value) {
//   transapi = false;
//       if(value.rescode!>= 200 && value.rescode!<=210){
//         if(value.status!= null && value.status!.isNotEmpty){
//         dialogResponce = value.status!;
//         }
//       }else {
//        dialogResponce = value.status!;
//       }
//       notifyListeners();
//   });
//   notifyListeners();
//   }
}
