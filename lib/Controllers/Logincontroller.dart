// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:convert';
import 'dart:developer';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Models/PaymentModel/PaymentModel.dart';
import 'package:clubapp/Models/ServiceModels/PostMemberAmt.dart';
import 'package:clubapp/Pages/Login/Widgets/PaymentWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Pages/PayementScreen/screen/PaymentScreen.dart';
import '../Service/GenerateOTP.dart';
import '../Models/ServiceModels/GetJWTTokenModel.dart';
import '../Service/VerifyOTP.dart';

class LoginCon extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  bool isclicked = false;
  bool hidePassword = true;
  bool get getHidepassword => hidePassword;

  FocusNode focusNode = FocusNode();
  Config config = new Config();
  // otp
  bool boxenable = true;
  bool get getboxenable => boxenable;
  bool userboxenable = false;
  bool get getuserboxenable => userboxenable;

  bool otpcompleted = true;
  bool get getotpcompleted => otpcompleted;
  // bool usergray = true;
  // bool get getusergray => usergray;

  bool resendOTP = false;
  bool get getresendOTP => resendOTP;

  String otopErrorText = '';
  // bool userresendOTP = false;
  // bool get getuserresendOTP => userresendOTP;

  // bool isButtonDisabled = false;
  // bool get getisButtonDisabled => isButtonDisabled;
  // bool userisButtonDisabled = true;
  // bool get getuserisButtonDisabled => userisButtonDisabled;

  bool timmervisible = false;
  bool get gettimmervisible => timmervisible;

  bool isdialogLoad = false;
  String amtapiMsg = '';

  init() {
    restAll();
  }

  restAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    isclicked = false;
    hidePassword = true;
    boxenable = true;
    userboxenable = false;
    otpcompleted = true;
    timmervisible = false;
    resendOTP = false;
    otopErrorText = '';
    focusNode = FocusNode();
    paymntCnt = List.generate(5, (i) => TextEditingController());
    isdialogLoad = false;
    amtapiMsg = '';
    notifyListeners();
  }

  void obsecure() {
    hidePassword = !hidePassword;
    notifyListeners();
  }

  validateLogin() async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();
      await HelperFunctions.saveMobile(mycontroller[0].text);

      await GetJWTToken.getValues('Authenticate/AuthorizationwithMobileNo')
          .then((value) async {
        isclicked = false;
        notifyListeners();
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          log("data resp ${value.nameid}");
          HelperFunctions.saveUserName(value.nameid!);
          HelperFunctions.saveCreatedBYID(
              int.parse(value.httpWwwW3Org2001XmlSchemaInteger32!));

          HelperFunctions.saveMeetingType(int.parse(value.meetingType!));

          await HelperFunctions.saveDesignationId(
              int.parse(value.DesignationId!));
          // await  super.callPeriodApi(2);
          Future.delayed(const Duration(seconds: 2), () {
            Get.offAllNamed(RoutesName.splash);
          });
        } else {
          Get.defaultDialog(
              title: 'Alert', middleText: 'Wrong Credentials..!!');
        }
      });
      //   Future.delayed(Duration(seconds: 2),(){
      //   Get.offAllNamed(RoutesName.dashboard);
      //
      // });
    }
  }

  resendOtp(BuildContext context) {
    print("resent otpo");
    timmervisible = false;
    boxenable = false;
    resendOTP = false;
    notifyListeners();
    sendOTP(context);
  }

  bool isNumeric(String s) {
    if (s == null) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  // call period api
  String otp = '';
  Map<String, dynamic> mapvalue = {};
  sendOTP(BuildContext context) async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();

      await GenerateOTP.callApi(mycontroller[0].text).then((value) async {
        isclicked = false;
        notifyListeners();
        if (value.resCode! >= 200 && value.resCode! <= 210) {
          if (value.responceBody != null &&
              value.responceBody.toString().contains("token")) {
            mapvalue = json.decode(value.responceBody!);
            await HelperFunctions.saveCreatedBYID(
                int.parse(mapvalue["memberId"].toString()));
            showDialog<dynamic>(
                context: context,
                builder: (_) {
                  return LoginAmtWidget(
                    amont: mapvalue["regisAmount"],
                  );
                });
          } else if (isNumeric(value.responceBody.toString()) == true) {
            // Get.snackbar("OTP", value.responceBody!,
            // duration: Duration(seconds: 120));
            otp = value.responceBody!;
            resendOTP = true;
            timmervisible = true;
            boxenable = true;
            mycontroller[1].clear();
            focusNode.requestFocus();
            notifyListeners();
          }
        } else if (value.resCode! >= 400 && value.resCode! <= 410) {
          if (value.responceBody
              .toString()
              .toLowerCase()
              .contains("membership yet to approval")) {
            Get.defaultDialog(
                title: 'Alert', middleText: value.responceBody.toString());
          } else {
            Get.defaultDialog(
                title: 'Alert', middleText: value.responceBody.toString());
          }
        } else {
          Get.defaultDialog(
              title: 'Alert', middleText: 'Wrong Credentials..!!');
        }
      });
    }
  }

  /// otp
  managerpincodecompleted(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (mycontroller[1].text == otp) {
      print("Completed 1111");
      // print("same OTP:$randomgenerate" == mycontroller[6].text);
      otpcompleted = false;
      // usergray = false;
      // isButtonDisabled = true;
      // userisButtonDisabled = false;
      // timmervisible = false;
      boxenable = false;
      resendOTP = false;
      otopErrorText = '';
      await callverifyOTP();
    } else {
      resendOTP = true;
      otpcompleted = true;
      // timmervisible = true;
      // isButtonDisabled = true;
      // userisButtonDisabled = true;
// showOtpNotMatchedtDialog(context,"User OTP is not matched");
      otopErrorText = 'OTP Wrong..!!';
      mycontroller[1].clear();
    }
    notifyListeners();
  }

  onTime() {
    timmervisible = false;
    resendOTP = false;
    boxenable = false;
    mycontroller[1].clear();

    notifyListeners();
  }

////
  Future callverifyOTP() async {
    await VerifyOTP.getValues(mycontroller[0].text, otp).then((value) async {
      print("stcode2::" + value.stcode!.toString());
      print("res::" + value.exp!.toString());

      if (value.stcode! >= 200 && value.stcode! <= 210) {
        await HelperFunctions.saveMobile(mycontroller[0].text);
        await HelperFunctions.saveUserName(value.nameid!);
        await HelperFunctions.saveCreatedBYID(
            int.parse(value.httpWwwW3Org2001XmlSchemaInteger32!));
        // await  super.callPeriodApi(2); lekha.sk@novactech.in
        Get.closeAllSnackbars();
        await Future.delayed(const Duration(seconds: 2), () {
          Get.offAllNamed(RoutesName.splash);
        });
      } else if (value.stcode! >= 500) {
        resendOTP = false;
        timmervisible = false;
        boxenable = false;
        mycontroller[1].clear();
        notifyListeners();
        Get.defaultDialog(
            title: 'Alert', middleText: 'Couldn\'t connect server..!!');
      } else {
        resendOTP = false;
        timmervisible = false;
        boxenable = false;
        mycontroller[1].clear();
        notifyListeners();
        Get.defaultDialog(title: 'Alert', middleText: 'Mismatch OTP');
      }
    });
  }

// *** POST AMOUNT ****

  List<TextEditingController> paymntCnt =
      List.generate(5, (i) => TextEditingController());
  GlobalKey<FormState> formkeyDialog = GlobalKey<FormState>();
  postInitialAmt() async {
    Get.back();
    PostMemnberAmont data = new PostMemnberAmont(
        membersId: int.parse(mapvalue['memberId'].toString()),
        isPaid: 1,
        referanceNo: config.getUniqueID());

    String meth =
        'InnerWheel/PostmemberAmount?memberId=${int.parse(mapvalue['memberId'].toString())}';

    await PostMemnberAmont.getValues(meth, mapvalue["token"].toString(), data)
        .then((value) async {
      if (value.resCode! >= 200 && value.resCode! <= 210) {
        await HelperFunctions.saveMobile(mycontroller[0].text);
        Get.defaultDialog(
          title: 'Success',
          middleText: 'Successfully paid...!!',
        ).then((value) {
          Future.delayed(const Duration(seconds: 2), () {
            Get.offAllNamed(RoutesName.splash);
          });
        });
      } else {
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'Something went wrong...!!',
        );
      }
    });
  }

  gotoPaymentPage() async {
    if (formkeyDialog.currentState!.validate()) {
      PaymentModel paymentModel = new PaymentModel(
          title: "Payment Regarding for New Member Subscription",
          amount: double.parse(paymntCnt[0].text),
          reference: paymntCnt[2].text, typeId: '3');
      Get.to(() => PaymentScreen(
            titles: "Payment",
            payment: paymentModel,
            FPId: null,
            islogin: true,
          ));
    }
  }
}
