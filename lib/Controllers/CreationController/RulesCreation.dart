// ignore_for_file: unused_local_variable, unnecessary_new, prefer_interpolation_to_compose_strings, prefer_const_constructors, unnecessary_this

import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaDataApi.dart';
import 'package:clubapp/Controllers/Common/FileHandlings.dart';
import 'package:clubapp/Models/ServiceModels/BookModel/GetTitles.dart';
import 'package:clubapp/Models/ServiceModels/NotificationsModel.dart/NotificationApi.dart';
import 'package:clubapp/Models/ServiceModels/NotificationsModel.dart/Notifications.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/GetRulesMedia.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/PostRulesModel.dart';
import 'package:clubapp/Models/ServiceModels/RulesModel/RulesGetApi.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:clubapp/Widgets/OpenFileMediaOpt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../../Constant/Helper.dart';
import '../../Constant/RoutesNames.dart';
import '../../Models/ServiceModels/BookModel/GetBookMediaMap.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Service/GetJWTToken.dart';

class RulesCreationContoller extends ChangeNotifier with FilesHandling {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  // List<File> pdffile = [];
  Config config = new Config();

  bool isclicked = false;
  bool isclickednotify = false;

  List<String> values = [];
  FocusNode focusNode = FocusNode();

  QuillController controller = QuillController.basic();

  FocusNode editorFocusNode = FocusNode();
  // ! overide
    @override
  List<String> mediaURLS =[];
  
  @override
  List<File> selectedFiles =[];

    @override
   MediaDataApi ?mediaData;

  onDelete(index) {
    values.removeAt(index);
    notifyListeners();
  }

  resetAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    selectedFiles = [];
    values = [];
    focusNode = FocusNode();
    isclicked = false;
    mediaURLS = [];
    mediaData = null;
    isclickednotify = false;
    controller = QuillController.basic();
    editorFocusNode = FocusNode();
    delebtn = false;
    titles = [];
    filtertitle = [];
    notifyListeners();
    getTitilesData();
  }
  List<String> titles = [];
  List<String> filtertitle = [];

  getTitilesData()async{
    String meth = 'InnerWheel/GetruleDW';
    await GetTitles.getValues(meth).then((value) {
      if(value.stcode! >= 200 && value.stcode! <= 210){
        titles = value.titles!;
        filtertitle = titles;
      }
    });
  }
      // filter
      filterTitleList(String v) {
    if (v.isNotEmpty) {
       filtertitle = titles
          .where((e) =>
              e.toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
       filtertitle = titles;
      notifyListeners();
    }
  }

//    getrichTextData(QuillController controller)async{
//     var json = jsonEncode(controller.document.toDelta().toJson());
//     var myJSON = jsonDecode(json);
// controller2 = QuillController(
//           document: Document.fromJson(myJSON),
//           selection: TextSelection.collapsed(offset: 0));
//    }

  validateLogin(int periodId, RulesByPidm? bookID) async {
    if (formkey.currentState!.validate()) {
      isclicked = true;
      notifyListeners();
      String data = '';
      for (int i = 0; i < values.length; i++) {
        //String a in values
        if (i == values.length - 1) {
          data = data + values[i];
        } else {
          data = data + values[i] + ',';
        }
      }
      log(data.toString());
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      // RulesByPidm rulesdata = new RulesByPidm(
      RulesPost databook = new RulesPost(
          id: bookID==null? 0: bookID.id,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
          rulesTypeId: 1,
          createBy: createBy,
          createdOn:  bookID==null? config.currentDateOnly():
           bookID.createdOn,
          updateBy: createBy,
          updateOn: config.currentDateOnly(),
          tags: data,);
      Responce res = new Responce();
      res = await GetJWTTokenS.callApi();
     if (bookID != null){
         await callDeleteApi(bookID.id, res.responceBody!);
      }
    // *** COMMON
     await  fileUpload(res.responceBody!, 'uploarulesMedia', selectedFiles);
      if (mediaURLS.isEmpty) {
        Get.defaultDialog(
            title: 'Alert', 
            middleText: 'Something went wrong in file upload try again..!!');
        isclicked = false;
        notifyListeners();
        return;
      }
     // String meth = ;
       if (bookID != null){
       await updateBookApi('InnerWheel/UpdateRulesmaster/${bookID.id}',res,databook);
       }else
       {
     await   bookUpload('innerWheel/postRulesMaster',res,databook);
       }
    }
  }

  Future bookUpload(String meth,Responce res,RulesPost databook )async{
    await RulesPost.getValues(meth, res.responceBody!, databook)
          .then((resvalue) {
        if (resvalue.stCode! >= 200 && resvalue.stCode! <= 210) {
         // *** COMMON
          callPdfApi( res.responceBody!,resvalue.id,res.resCode!,'InnerWheel/PostRuleMediaMap');
        } else if (resvalue.stCode! >= 400 && resvalue.stCode! <= 410) {
          Get.defaultDialog(title: 'Try Again', middleText: 'Something went wrong..!!');
        }
      });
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
      chooseddate = "";
      chooseddate =
          "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
      mycontroller[cont].text = chooseddate;
      notifyListeners();
    });
  }

  TimeOfDay _timeOfDay = const TimeOfDay(hour: 18, minute: 30);
  String? codeValue;
  void showTime(BuildContext context) async {
    showTimePicker(context: context, initialTime: TimeOfDay.now())
        .then((value) {
      _timeOfDay = value!;

      mycontroller[3].text = _timeOfDay.format(context).toString();
    });
  }

  /// Edit codes
  ///
  mapValues(RulesByPidm bookData, List<RulesMediaByPidm> media) async {
    mycontroller[0].text = bookData.title;
    controller = getrichTextDataDtails(bookData.description);
    
    values = bookData.tags.split(',');

    //String url = 'http://192.168.0.162:1995/projectsMedia/Final_Notice_MTS2023_30062023.pdf';

    await downLoadMedia(media).then((value) {
    if(selectedFiles.isNotEmpty){
      mycontroller[2].text = '  ';
      notifyListeners();
    }
    });
  }

 
  QuillController getrichTextDataDtails(String json) {
    if (!json.contains("[{")) {
      QuillController controll = QuillController(
        document: Document.fromJson([
          {'insert': '$json\n'}
        ]), // "\n" is mandatory
        selection: TextSelection.collapsed(offset: 0),
      );
      return controll;
    }
    var myJSON = jsonDecode(json);
    QuillController controll = QuillController(
        document: Document.fromJson(myJSON),
        selection: TextSelection.collapsed(offset: 0));
    return controll;
  }




  void deleteFile(int ind) {
    selectedFiles.removeAt(ind);
    notifyListeners();
  }

  Future callDeleteApi(int bookID, String token) async {
    String url = 'InnerWheel/DeleteRuleMediaMap?rulesId=$bookID';
    await ServiceDelete.callApi(url, token);
  }

 Future updateBookApi(String meth,Responce res,RulesPost databook)async{
     await RulesPost.putValues(meth, res.responceBody!, databook)
          .then((resvalue) {
        if (resvalue.stCode! >= 200 && resvalue.stCode! <= 210) {
          callPdfApi(res.responceBody!,resvalue.id,res.resCode!,'InnerWheel/PostRuleMediaMap');
        } else if (resvalue.stCode! >= 400 && resvalue.stCode! <= 410) {
          Get.defaultDialog(
          title: 'Try Again', middleText: 'Something went wrong..!!');
        }
      });
  }

  refreshafterUpdate() async {
    Get.offAllNamed(RoutesName.dashboard);
  }

  void removeFiles(int index) {
    this.selectedFiles.removeAt(index);
    notifyListeners();
  }

  SendNotifications(int bookID) async {
    //NotifyModel notifymsg
    isclickednotify = true;
    notifyListeners();
    NotifyModel notify = new NotifyModel(
        msg:
            'Open the club app and view the recent updates on books..!!', //notifymsg.msg,
        title: 'New Rules created..!!', //notifymsg.title,
        to: 'innerwheel');

    await SendNotifiactions.getGlobalData(notify, bookID, 'Rules').then((value) {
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

  void getFiels(BuildContext context) async {
  await  sheetbottom(context,openGalary,openFiles);
  }
  

 openGalary()async{
   await selectFiles(MediaTypes.Photo);
    selectedFiles.isNotEmpty?mycontroller[2].text = '  ' : mycontroller[2].text = '';
     Get.back();
     notifyListeners();
  }

 openFiles()async{
   await selectFiles(MediaTypes.Files);
    selectedFiles.isNotEmpty?mycontroller[2].text = '  ' : mycontroller[2].text = '';
     Get.back();
     notifyListeners();
  }

    // ! *** DELETE FUNCTIONS
bool delebtn = false;
 void deletebookApi(int bookID)async{
  delebtn = true;
  notifyListeners();
      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
    String url = 'InnerWheel/DeleteRules/$bookID';
    await ServiceDelete.callApi(url, UserDetails.token).then((value){
       delebtn = false;
       Get.back();
    });
  }

}
