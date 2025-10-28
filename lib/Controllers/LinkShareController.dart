import 'package:clubapp/Constant/UserDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Models/ServiceModels/LinkModel/LinkModel.dart';
import '../Models/ServiceModels/ResPonceModel.dart';
import '../Service/GetJWTToken.dart';
import '../Service/ServiceGet.dart';
import '../Service/ServicePut.dart';

class LinkshareContoller extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(5, (i) => TextEditingController());

  List<LinkModel> dataLink = [];
  reset(String Screen) {
    mycontroller = List.generate(5, (i) => TextEditingController());
    dataLink = [];
    apiMsg = '';
    apicalled = false;
    postapicalled = false;
    callGetMbLinkText(Screen);
    notifyListeners();
  }

  String apiMsg = '';
  bool apicalled = false;
  bool postapicalled = false;

  callGetMbLinkText(String Screen) async {
    apicalled = true;
    notifyListeners();
    apiMsg = '';
    String urls = 'InnerWheel/Getinvitecontent';

    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(urls, UserDetails.token);

    if (res.resCode! >= 200 && res.resCode! <= 210) {
      dataLink = linkModelFromJson(res.responceBody!);
      if (dataLink.isEmpty) {
      } else if (dataLink.isNotEmpty) {
        if (Screen.toLowerCase().contains('mobile app')) {
          mycontroller[0].text = dataLink[0].inviteContent;
        } else if (Screen.toLowerCase().contains('new member')){
          mycontroller[0].text = dataLink[0].formLink;
        }else if(Screen.toLowerCase().contains('social')){
          mycontroller[0].text = dataLink[0].socialMediaContent;
        }
      }
    } else {
      apiMsg = 'Serever not responding';
    }
    apicalled = false;
    notifyListeners();
  }

  // callGetJotFormLink(){

  // }

  // PostMBLink(){

  // }

  postJotFormLink(int screen) async {
    if (formkey.currentState!.validate()) {
      LinkModel data = LinkModel(
          id: dataLink[0].id,
          inviteContent: screen == 1 ? mycontroller[0].text : '',
          formLink: screen == 2 ? mycontroller[0].text : '',
           socialMediaContent: screen == 3?mycontroller[0].text : '');
      Map<String, dynamic> json = linkModelToJson(data);

      String urls = 'InnerWheel/PostInvitecontent';

      Responce res = Responce();
      postapicalled = true;
      notifyListeners();
      // res = await GetJWTTokenS.callApi();

      res = await ServicePutwithBody.callApi(urls, UserDetails.token, json);
      postapicalled = false;
      notifyListeners();
      if (res.resCode! >= 200 && res.resCode! <= 210) {
        Get.defaultDialog(
                title: 'Success', middleText: 'Successfully updated..!!')
            .then((value) {
          apiMsg = '';
          apicalled = false;
          dataLink.clear();
          notifyListeners();
          reset(
              screen == 1 ? "Mobile App Link" :screen == 2 ?  "New Member Application Form":"Social Media");
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Server not responding try again..!!')
            .then((value) {});
      }
    }
  }
}
