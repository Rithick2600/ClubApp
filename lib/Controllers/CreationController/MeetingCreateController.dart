// ignore_for_file: unused_local_variable, unnecessary_new, prefer_interpolation_to_compose_strings

import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/GetMeettings/PostFood.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Constant/Configuration.dart';
import '../../Constant/Helper.dart';
import '../../Constant/RoutesNames.dart';
import '../../Models/DropDown.dart';
import '../../Models/ServiceModels/GetMeettings/GetMeetings.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/NotificationApi.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/Notifications.dart';
import '../../Models/ServiceModels/PostModels/MeetingPost.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Service/FileUpload2.dart';
import '../../Service/GetJWTToken.dart';

class MeetingCreatCon extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  List<File> files = [];
  Config config = new Config();
  bool isclicked = false;

  List<String> values = [];

  List<String> mediaUrls = [];
  List<bool> attendancechoosed = [false, false];
  List<bool> foodchoosed = [false, false];

  FocusNode focusNode = FocusNode();
  // List<FilesData> filedata = [];

  String meetdateServer = '';
  String lastregdateServer = '';
  List<DropDownValue> meetingList = [];
  String? selectedMeetingDrop;

// notifications

  bool isclickednotify = false;

  onDelete(index) {
    values.removeAt(index);
    notifyListeners();
  }

  resetAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    files = [];
    values = [];
    focusNode = FocusNode();
    isclicked = false;
    // filedata = [];
    meetdateServer = '';
    lastregdateServer = '';
    mediaUrls = [];
    attendancechoosed = [false, false];
    foodchoosed = [false, false];
    selectedMeetingDrop = null;
    isclickednotify = false;
    delebtn = false;
    addMeetingvalue();
    notifyListeners();
  }

  addMeetingvalue() {
    meetingList.clear();
    for (int i = 0; i < Default.meetingData.length; i++) {
      meetingList.add(DropDownValue(
          code: Default.meetingData[i].id,
          value: Default.meetingData[i].meetingDescription));
    }
  }

  getFiels() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      // filedata = [];
      this.files = files;
      mycontroller[11].text = '  ';
      // for(int i=0; i<files.length; i++){
      //   List<int> intdata = files[i].readAsBytesSync();

      //   filedata.add(FilesData(
      // fileBytes: base64Encode(intdata),
      // fileName: files[i].path.split('/').last));
      // }
      notifyListeners();
      mycontroller[11].text = ' ';
    } else {}
  }

  String addressfunc() {
    return "${mycontroller[6].text},${mycontroller[7].text},${mycontroller[8].text},${mycontroller[9].text},${mycontroller[10].text}";
  }

  meetingChoosed(String res) {
    selectedMeetingDrop = res;
    notifyListeners();
  }

  int getmeetingId(String val) {
    for (int i = 0; i < meetingList.length; i++) {
      if (val == meetingList[i].value) {
        return meetingList[i].code;
      }
    }
    return -1;
  }

  Future postFoodType(String token, int meetID) async {
    FoodTypePost fp = FoodTypePost(
        id: 0, meetingId: meetID, foodPreferance: mycontroller[8].text);

    String meth = 'InnerWheel/PostMeetingFood';
    await FoodTypePost.getValues(meth, token, fp).then((fpVal) {
      if (fpVal.resCode! >= 200 && fpVal.resCode! <= 210) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Sucessfully Published..!!')
            .then((value) {
          Get.back();
        });
      } else {
        Get.defaultDialog(
            title: 'Try Again', middleText: 'Something went wrong..!!');
      }
    });
  }

  validateLogin(int periodId) async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();
      String data = '';
      for (int i = 0; i < values.length; i++) {
        if (i == values.length - 1) {
          data = data + values[i];
        } else {
          data = data + values[i] + ',';
        }
      }
      log(data.toString());
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      MeetingPostModel eventPost = new MeetingPostModel(
        id: 0, periodId: periodId,
        title: mycontroller[0].text.toString().trim(),
        description: mycontroller[1].text,
        meetingtype: getmeetingId(selectedMeetingDrop!),
        meetingTs: config.combaineDate2(mycontroller[2].text,
            config.onlytimeFormat24(mycontroller[3].text)),
        // config.serverFomDateTime(mycontroller[2].text, mycontroller[3].text),
        meetingVenue: mycontroller[6].text, //addressfunc(),
        meetingUrl: mycontroller[5].text,
        lastDtToReg: config.currentDateTimeWithTS(),
        //lastregdateServer,
        // config.serverFomDate(mycontroller[4].text),
        createdBy: createBy, createdOn: config.currentDateOnly(),
        updatedBy: createBy, updatedOn: config.currentDateOnly(),
        attendance: 'ATTENDING,NOT ATTENDING',
        fromTime: mycontroller[3].text,
        toTime: mycontroller[7].text,
      );

      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      // await fileUpload(res.responceBody!);
      String meth = 'InnerWheel/PostMeeting';
      isclicked = true;
      notifyListeners();
      await MeetingPostModel.getValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          //  callMediaApi(resvalue);
          postFoodType(UserDetails.token, resvalue.id!);
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: 'Something went wrong..!!');
        }
      });
    }
  }

  callMediaApi(MeetingPostModel resvalue) async {
    if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();

      int statusSuccess = 0;
      for (int i = 0; i < mediaUrls.length; i++) {
        MeetingMediaDtos eventstrem = MeetingMediaDtos(
          id: 0,
          meetingId: resvalue.id,
          mediaType: 0,
          mediaUrl: '', //mediaUrls[i],
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: mediaUrls[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        String meth = 'InnerWheel/PostmeetingMedia';
        await MeetingMediaDtos.getValues(meth, UserDetails.token, eventstrem)
            .then((bookPDFvalue) {
          if (bookPDFvalue.rescode! >= 200 && bookPDFvalue.rescode! <= 210) {
            statusSuccess = statusSuccess + 1;
          } else {
            // statusSuccess = statusSuccess + 1;
          }
        });
      }

      isclicked = false;
      notifyListeners();

      if (statusSuccess == mediaUrls.length) {
        Get.defaultDialog(
                title: 'Alert', middleText: 'Sucessfully Published..!!')
            .then((value) {
          Get.back();
        });
      } else if (statusSuccess > 0) {
        Get.defaultDialog(title: 'Alert', middleText: 'Partially Published..!!')
            .then((value) {
          // Get.back();
        });
      } else {
        Get.defaultDialog(
                title: 'Alert',
                middleText: 'Something went wrong try again..!!')
            .then((value) {});
      }
    } else {}
  }

  Future fileUpload(String token) async {
    int statusSuccess = 0;
    for (int i = 0; i < this.files.length; i++) {
      await FileUpLoadApi.filesend(this.files[i], token, 'uploadMeetingMedia')
          .then((valueres) {
        if (valueres.resCode! >= 200 && valueres.resCode! <= 210) {
          mediaUrls.add(valueres.responceBody!);
          statusSuccess = statusSuccess + 1;
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
                  title: 'Try again...!!!',
                  middleText: '${valueres.responceBody}')
              .then((value) {});
        }
      });
    }
  }

  void showDate(BuildContext context, int cont) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
    ).then((value) {
      if (value == null) {
        return;
      }
      String chooseddate = value.toString();
      var date = DateTime.parse(chooseddate);
      if (Config.validateYear(date)) {
        chooseddate = "";
        chooseddate =
            "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
        mycontroller[cont].text = chooseddate;
        if (cont == 2) {
          meetdateServer =
              "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
        } else {
          lastregdateServer =
              "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
        }
      } else {
        Get.defaultDialog(
            title: 'Alert', middleText: 'choosed Year not match..!!');
      }
      notifyListeners();
    });
  }

  TimeOfDay _timeOfDay = const TimeOfDay(hour: 18, minute: 30);
  String? codeValue;
  TimeOfDay? totime;
  void showTime(BuildContext context, int cont, [TimeOfDay? totime]) async {
    TimeOfDay _selectedTime = TimeOfDay.now();
    if (mycontroller[cont].text.isNotEmpty) {
      print("Show Time::" + mycontroller[cont].text.toString());
      List<String> Time2 = [];
      List<String> noonSplit = [];
      String hours;
      String min;
      String noon;
      Time2 = mycontroller[cont].text.toString().split(':');
      hours = Time2[0].toString();
      noonSplit = Time2[1].split(' ');
      min = noonSplit[0];
      noon = noonSplit[1].toString().trim();
      print("Show Time2::" + Time2.toString());
      print("Show HOURS::" + hours.toString());
      print("Show MIN::" + min.toString());
      print("Show NOON::" + noon.toString());
      if (noon == 'PM') {
        hours = (int.parse(hours) + 12).toString();
      }

      _selectedTime = TimeOfDay(
          hour: int.parse(hours),
          minute: int.parse(min)); // Set initial time here
    }

    showTimePicker(context: context, initialTime: _selectedTime
            //(cont == 3 || this.totime == null)?TimeOfDay.now():totime!
            )
        .then((value) {
      _timeOfDay = value!;
      if (cont == 3) {
        this.totime = _timeOfDay;
      }
      mycontroller[cont].text = _timeOfDay.format(context).toString();
            print("mycontroller::" + mycontroller[cont].text.toString());

    });
  }

  chooseAttendance(int index) {
    attendancechoosed[index] = !attendancechoosed[index];
    notifyListeners();
  }

  void selectedattenDance() {
    mycontroller[7].text = ''; //ATTENDING, NOT ATTENDING
    if (attendancechoosed[0] == true) {
      mycontroller[7].text = mycontroller[7].text + "ATTENDING";
    }
    if (attendancechoosed[1] == true) {
      if (mycontroller[7].text.isNotEmpty) {
        mycontroller[7].text = mycontroller[7].text + ",NOT ATTENDING";
      } else {
        mycontroller[7].text = mycontroller[7].text + "NOT ATTENDING";
      }
    }
    notifyListeners();
  }

  chooseFoodtype(int index) {
    foodchoosed[index] = !foodchoosed[index];
    notifyListeners();
  }

  void selectFood() {
    mycontroller[8].text = '';
    if (foodchoosed[0] == true) {
      mycontroller[8].text = mycontroller[8].text + "NON VEG";
    }
    if (foodchoosed[1] == true) {
      if (mycontroller[8].text.isNotEmpty) {
        mycontroller[8].text = mycontroller[8].text + ",VEG";
      } else {
        mycontroller[8].text = mycontroller[8].text + "VEG";
      }
    }
    notifyListeners();
  }

  // edit

  void mapValues(MeetingByPidm selectedMeeting) {
    print('test' + selectedMeeting.toTime.toString());
    mycontroller[0].text = selectedMeeting.title;
    mycontroller[2].text = config.getDateOnly(selectedMeeting.meetingTs);
    mycontroller[3].text = config.splitTime24HrTo12(selectedMeeting.meetingTs
        .toString()); //config.getTimeOnly(selectedMeeting.meetingTs);
    mycontroller[5].text = selectedMeeting.meetingUrl;
    mycontroller[6].text = selectedMeeting.venue;
    mycontroller[7].text = selectedMeeting.toTime.toString();
    if (selectedMeeting.meetingFoodMasters.isNotEmpty) {
      mycontroller[8].text =
          selectedMeeting.meetingFoodMasters.last.foodPreferance;
      getchoosedMeeting(selectedMeeting.meetingType);
    }

    if (selectedMeeting.meetingMemberPreferance.isNotEmpty) {
      //  mycontroller[7].text = selectedMeeting.meetingMemberPreferance;
    }
  }

  getchoosedMeeting(int id) {
    for (int i = 0; i < meetingList.length; i++) {
      if (meetingList[i].code == id) {
        selectedMeetingDrop = meetingList[i].value;
      }
    }

    notifyListeners();
  }

  //InnerWheel/PutMeetings/1003

  validateUpdate(int periodId, MeetingByPidm selectedMeeting) async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();
      String data = '';
      for (int i = 0; i < values.length; i++) {
        if (i == values.length - 1) {
          data = data + values[i];
        } else {
          data = data + values[i] + ',';
        }
      }
      log(data.toString());
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      MeetingPostModel eventPost = new MeetingPostModel(
        id: selectedMeeting.meetingMaster, periodId: periodId,
        title: mycontroller[0].text.toString().trim(),
        description: mycontroller[1].text,
        meetingtype: getmeetingId(selectedMeetingDrop!),
        meetingTs: config.combaineDate2(mycontroller[2].text,
            config.onlytimeFormat24(mycontroller[3].text)),
        // config.serverFomDateTime(mycontroller[2].text, mycontroller[3].text),
        meetingVenue: mycontroller[6].text, //addressfunc(),
        meetingUrl: mycontroller[5].text,
        lastDtToReg: config.currentDateTimeWithTS(),
        //lastregdateServer,
        // config.serverFomDate(mycontroller[4].text),
        createdBy: createBy, createdOn: selectedMeeting.createdOn,
        updatedBy: createBy, updatedOn: config.currentDateOnly(),
        attendance: 'ATTENDING,NOT ATTENDING',
        fromTime: mycontroller[3].text,
        toTime: mycontroller[7].text,
      );

      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      String meth = 'InnerWheel/PutMeetings/${selectedMeeting.meetingMaster}';
      isclicked = true;
      notifyListeners();
      await MeetingPostModel.updateValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          postFoodType(UserDetails.token, resvalue.id!);
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: 'Something went wrong..!!');
        }
      });
    }
  }

  refreshafterUpdate() async {
    Get.offAllNamed(RoutesName.dashboard);
  }

// notifications

  SendNotifications(int fundID) async {
    //NotifyModel notifymsg
    isclickednotify = true;
    String meetingName =
        (await HelperFunctions.getMeetingTypeName()).toString();
    notifyListeners();
    NotifyModel notify = new NotifyModel(
        msg:
            'Open the club app and view the recent updates on meetings..!!', //notifymsg.msg,
        title: 'New meeting created..!!', //notifymsg.title,
        to: meetingName);

    await SendNotifiactions.getGlobalData(notify, fundID, 'meeting')
        .then((value) {
      isclickednotify = false;
      notifyListeners();
      if (value.statusCode! >= 200 && value.statusCode! <= 210) {
        Get.defaultDialog(
          title: 'Success',
          middleText: 'Notification Successfully sent..!!',
        );
      } else {
        Get.defaultDialog(
          title: 'Failed',
          middleText: 'Notification not sent..!!',
        );
      }
    });
  }

  // ! *** DELETE FUNCTIONS
  bool delebtn = false;
  void deleteMeetingApi(int meetingID) async {
    delebtn = true;
    notifyListeners();
    // Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String url = 'InnerWheel/DeleteMeetingmaster/$meetingID';
    await ServiceDelete.callApi(url, UserDetails.token).then((value) {
      delebtn = false;
      Get.back();
    });
  }
}
