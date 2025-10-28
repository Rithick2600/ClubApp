import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/GetPanDetails/GetPanDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Models/ServiceModels/GetPanDetails/UpdatePan.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';

class PanController extends ChangeNotifier {
  List<GetPanDetailsBUser> getallPanDetails = [];
  List<GetPanDetailsBUser> filtergetallPanDetails = [];

  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  bool isdialogLoad = false;
  String errorMsg = '';
  bool isupdated = false;
  TextEditingController searchTxtCont = new TextEditingController();

  String paymentModeUPI = '';
  init() {
    clear();
    callApi();
  }

  clear() async {
    mycontroller = List.generate(20, (i) => TextEditingController());
    getallPanDetails.clear();
    filtergetallPanDetails.clear();
    isdialogLoad = false;
    errorMsg = '';
    isupdated = false;
    paymentModeUPI = '';
    searchTxtCont = new TextEditingController();
    notifyListeners();
  }

  Future swipeRefreshIndiactor() async {
    init();
  }

  callApi() async {
    String meth = 'InnerWheel/GetmemberListByPan';
    await GetPanDetailsBUserApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          getallPanDetails = value.Projectlist!;
          filtergetallPanDetails = getallPanDetails;
          notifyListeners();
        } else {
          Get.defaultDialog(
                  title: 'Alert', middleText: 'No data found try again..!!')
              .then((value) {
            Get.back();
          });
        }
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again..!!')
            .then((value) {
          Get.back();
        });
      }
    });
  }

  filterList(String v) {
    if (v.isNotEmpty) {
      filtergetallPanDetails = getallPanDetails
          .where((e) =>
              e.firstName.toLowerCase().contains(v.toLowerCase()) ||
              e.lastName.toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filtergetallPanDetails = getallPanDetails;
      notifyListeners();
    }
  }

  maptoTextField(int ind) async {
    mycontroller[0].text =
        getallPanDetails[ind].firstName + " " + getallPanDetails[ind].lastName;

    if (getallPanDetails[ind].ispanorAdhar == 1) {
      mycontroller[1].text = getallPanDetails[ind].pan;
      paymentModeUPI = "2";
    } else {
      mycontroller[1].text = getallPanDetails[ind].aadharNo;
      paymentModeUPI = "1";
    }
    notifyListeners();
  }

  postPanApi(GetPanDetailsBUser data) async {
    if (formkey.currentState!.validate()) {
      isdialogLoad = true;
      errorMsg = '';
      notifyListeners();
      String meth = 'InnerWheel/UpdatePan?Id=${data.id}';
      PostPanDetails postpan =
          new PostPanDetails(id: data.id,
           pan: paymentModeUPI == '2'?
           mycontroller[1].text :null,
            aadar: paymentModeUPI == '1'?
           mycontroller[1].text :null, isPanorAdhaar:int.parse(paymentModeUPI));
      Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await PostPanDetails.putValues(meth, UserDetails.token, postpan)
          .then((value) {
        if (value.stcode! >= 200 && value.stcode! <= 210) {
          isdialogLoad = false;
          errorMsg = 'Successfully updated..!!';
          isupdated = true;
          notifyListeners();
        } else {
          isdialogLoad = false;
          errorMsg = 'Something went wrong try again...!!';
          notifyListeners();
        }
      });
    }
  }

  bool isValidPanCardNo(String panCardNo) {
    String regex = "[A-Z]{5}[0-9]{4}[A-Z]{1}";

    final alphanumeric = RegExp(regex);

    if (panCardNo == 'null') {
      return false;
    }

    print("datatta: " + alphanumeric.hasMatch('$panCardNo').toString());
    return alphanumeric.hasMatch('$panCardNo');
  }

  bool isValidAdharCardNo(String panCardNo) {
    String regex = '[0-9]{12}';

    final alphanumeric = RegExp(regex);

    if (panCardNo == 'null') {
      return false;
    }

    print("datatta: " + alphanumeric.hasMatch('$panCardNo').toString());
    return alphanumeric.hasMatch('$panCardNo');
  }

  paymentMode(String mode, index) {
    if (mode == '1') {
      paymentModeUPI = mode;
      mycontroller[1].text = getallPanDetails[index].aadharNo;
    }
    if (mode == '2') {
      paymentModeUPI = mode;
      mycontroller[1].text = getallPanDetails[index].pan;
    }
    notifyListeners();
  }
}
