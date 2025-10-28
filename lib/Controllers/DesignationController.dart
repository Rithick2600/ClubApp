import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/DesignationSetupModel/GetAllDesignationModel.dart';
import 'package:clubapp/Models/ServiceModels/DesignationSetupModel/GetAllMeetings.dart';
import 'package:clubapp/Models/ServiceModels/DesignationSetupModel/PostDesignationModel.dart';
import 'package:clubapp/Models/ServiceModels/DesignationSetupModel/PostMeetingType.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Models/ServiceModels/ResPonceModel.dart';

class DesignationController extends ChangeNotifier {
  TextEditingController designationName = TextEditingController();
  TextEditingController meetingName = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  GlobalKey<FormState> formkeyMeeting = GlobalKey<FormState>();

  List<GetAllMeetingType> meetingtype = [];
  String rights = '0';

  String apicalleddes = '';
  String apicalledmeet = '';
  init() {
    clear();
    callApi();
    callGetMeetingApi();
  }

  clear() {
    designationName = TextEditingController();
    designationlist.clear();
    meetingName = TextEditingController();
    rights = '0';
    apicalleddes = '';
    apicalledmeet = '';
    notifyListeners();
  }

  List<GetDesignations> designationlist = [];
  String desApiCalled = '';
  Future<List<GetDesignations>?> callApi() async {
    String meth = 'InnerWheel/GetAllDesignation';
    await GetDesignationsApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          apicalleddes = '';
          designationlist = value.Projectlist!;
          Default.designationdata = designationlist;
          notifyListeners();
          return designationlist;
        } else {
          apicalleddes = 'No Designation found create it..!!';
        }
      } else {
        apicalleddes = 'Cant reach out server try again..!!';
      }
      notifyListeners();
    });
    return designationlist;
  }

  selectroghts(String data) {
    rights = data;
    notifyListeners();
  }

  callPostapi() async {
    String meth = 'InnerWheel/CreateDesignation';
    PostDesignationsApi postDesignations = new PostDesignationsApi(
        id: 0,
        designation: designationName.text,
        fullrights: int.parse(rights));
    await PostDesignationsApi.getValues(meth, postDesignations).then((value) {
      if (value.resCode! >= 200 && value.resCode! <= 210) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Successfully created..!!')
            .then((value) {
          clear();
          Get.back();
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again..!!')
            .then((value) {});
      }
    });
  }

  validateDesignation() {
    if (formkey.currentState!.validate()) {
      callPostapi();
    }
  }

  // meeting apis

  Future<List<GetAllMeetingType>?> callGetMeetingApi() async {
    String meth = 'InnerWheel/GetMeetingTypesMaster';
    await GetMeetingtypeApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          meetingtype = value.Projectlist!;
          Default.meetingData = meetingtype;
          // Default.meetingData.add(GetAllMeetingType(
          // id: 0, meetingDescription: ""));
          notifyListeners();
          return meetingtype;
        } else {
          apicalledmeet = 'No Designation found create it..!!';
        }
      } else {
        apicalledmeet = 'Cant reach out server try again..!!';
      }
      notifyListeners();
    });
    return meetingtype;
  }

  postMeeting() async {
    String meth = 'InnerWheel/postmeetingTypes';
    PostMeetingType postMeeting =
        PostMeetingType(id: 0, meetingDescription: meetingName.text);
    await PostMeetingType.getValues(meth, postMeeting).then((value) {
      if (value.resCode! >= 200 && value.resCode! <= 210) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Successfully created..!!')
            .then((value) {
          clear();
          Get.back();
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again..!!')
            .then((value) {});
      }
    });
  }

  validateMeeting() {
    if (formkeyMeeting.currentState!.validate()) {
      postMeeting();
    }
  }

  // *** DELETE VOUCHER ****
  bool delete = false;
  void deleteDesign(String api) async {
    String meth = 'InnerWheel/$api';
    //';
    delete = true;
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    await ServiceDelete.callApi(meth, UserDetails.token).then((value) {
      delete = false;
      notifyListeners();
      init();
    });
  }
}
