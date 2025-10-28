import 'dart:developer';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Pages/PayementScreen/screen/PaymentScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class DonationController extends ChangeNotifier {
  GlobalKey<FormState> formkeyDialog = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  bool isclicked = false;
  Config config = new Config();

  init() {
    mycontroller = List.generate(20, (i) => TextEditingController());
    isclicked = false;
    notifyListeners();
  }

  upenUpi()async{
   String url = 'upi://pay?pa=pocketswallet@icici&pn=PocketsWallet&tr=EZY360041086221&am=5.00&cu=INR&orgid=400011&mc=5411&sign=MEUCIQDAs6Dz5JV305BVYuGtv044d0fT1EH1YJ1Wzum6wkay+AIgLz2HGvHbUARtHtFPHl5fdlcEI3azC7B0iMa9cwHufnw=';
   //'upi://pay?pn=bala&pa=8610659136445@paytm&am=10.00&tn=1fdfd&tr=15331758';
  var vul = Uri.parse(url);
  bool? isSuccess = await  config.launchPayment(vul).then((value){
    log("After retuned..");
  });
  log("message: ${isSuccess}");
  await awaitsFunctiuons();
  }




  Future awaitsFunctiuons()async{
    log("fhgjjhgjhgj");
  }

   Future<void> _launchUniversalLinkIos(Uri url) async {
    final bool nativeAppLaunchSucceeded = await launchUrl(
      url,
      mode: LaunchMode.externalNonBrowserApplication,
    );
    if (nativeAppLaunchSucceeded) {
      // await launchUrl(
      //   url,
      //   mode: LaunchMode.inAppWebView,
      // );
    }
  }

  postDonations() async {
    if (formkeyDialog.currentState!.validate()) {
      PaymentModel paymentModel = new PaymentModel(
        title: "Payment Regarding for donation",
         amount: double.parse(mycontroller[0].text), 
        reference: mycontroller[2].text, typeId: '2');
      Get.to(()=>PaymentScreen(titles: "Payment",
       payment: paymentModel));
    // upenUpi();
  //  String url = 'upi://pay?pa=pocketswallet@icici&pn=PocketsWallet&tr=EZY360041086221&am=5.00&cu=INR&orgid=400011&mc=5411&sign=MEUCIQDAs6Dz5JV305BVYuGtv044d0fT1EH1YJ1Wzum6wkay+AIgLz2HGvHbUARtHtFPHl5fdlcEI3azC7B0iMa9cwHufnw=';
  //   _launchUniversalLinkIos(Uri.parse(url));
    //   isclicked = true;
    //   notifyListeners();
    //   FundPostAmt postamt = FundPostAmt(
    //       id: 0,
    //       periodId: UserDetails.periodID,
    //       memberId: UserDetails.memberId,
    //       donationDt: config.currentDateTimeWithTS(),
    //       fprojectId: 0,
    //       amount:mycontroller[0].text.isEmpty?0: int.parse(mycontroller[0].text.toString().trim()),
    //       referenceNo: mycontroller[2].text,
    //       remarks: mycontroller[2].text);
    //   String meth = 'InnerWheel/PostAnonymusDonation';
    //   await FundPostAmt.getValues(meth, postamt).then((value) {
    //     if (value.resCode! >= 200 && value.resCode! <= 210) {
    //       isclicked = false;
    //       notifyListeners();
    //       Get.defaultDialog(title: 'Alert', middleText: 'Successfully paid..!!')
    //           .then((value) {
    //         Get.back();
    //       });
    //     } else {
    //       isclicked = false;
    //       notifyListeners();
    //       Get.defaultDialog(
    //           title: 'Alert',
    //           middleText: value.responceBody!.isEmpty?              
    //           'Some thing went wrong try again..!!':
    //            value.responceBody!
    //           );
    //     }
    //   });
     }
  }
}
