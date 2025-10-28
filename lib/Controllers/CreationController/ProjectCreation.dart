// ignore_for_file: prefer_const_constructors, unnecessary_new

import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaDataApi.dart';
import 'package:clubapp/Controllers/Common/FileHandlings.dart';
import 'package:clubapp/Models/ServiceModels/BookModel/GetTitles.dart';
import 'package:clubapp/Widgets/OpenFileMediaOpt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../../Constant/Helper.dart';
import '../../Constant/RoutesNames.dart';
import '../../Models/ServiceModels/FundModel/FundModel.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/NotificationApi.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/Notifications.dart';
import '../../Models/ServiceModels/ProjectModel/GetProjectMediaModel.dart';
import '../../Models/ServiceModels/ProjectModel/GetProjectModel.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Service/GetJWTToken.dart';
import '../../Models/ServiceModels/PostModels/ProjectPost.dart';
import '../../Service/ServiceDelete.dart';

class ProjectCrtCon extends ChangeNotifier with FilesHandling {
  Config config = Config();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  //  List<File> selectedFiles = [];
  bool isclicked = false;
  bool isclickednotify = false;
  String prjdateServer = '';
  bool descriptionisEmpty = false;
  QuillController controller = QuillController.basic();
  FocusNode editorFocusNode = FocusNode();

  @override
  MediaDataApi? mediaData;

  @override
  List<String> mediaURLS = [];

  @override
  List<File> selectedFiles = [];
  resetAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    selectedFiles = [];
    // filedata = [];
    prjdateServer = '';
    isclicked = false;
    mediaURLS = [];
    mediaData = null;
    controller = QuillController.basic();
    isclickednotify = false;
    editorFocusNode = FocusNode();
    delebtn = false;
    titles = [];
    filtertitle = [];
    fundID = 0;
    descriptionisEmpty = false;
    notifyListeners();
    getTitilesData();
  }

   List<String> titles = [];
  List<String> filtertitle = [];

  getTitilesData()async{
    String meth = 'InnerWheel/GetProjectsDw';
    await GetTitles.getValues(meth).then((value) {
      if(value.stcode! >= 200 && value.stcode! <= 210){
        titles = value.titles!;
        filtertitle = titles;
      }
    });
  }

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


  onDelete(index) {
    // values.removeAt(index);
    notifyListeners();
  } 

  void showDate(BuildContext context, int cont) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    ).then((value) {
      if (value == null) {
        return;
      }
      String chooseddate = value.toString();
      var date = DateTime.parse(chooseddate);
      if(Config.validateYear(date)){
         chooseddate = "";
      chooseddate = "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
      mycontroller[cont].text = chooseddate;
      prjdateServer = "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
      }else{
        Get.defaultDialog(
          title: 'Alert',
          middleText: 'choosed Year not match..!!'
        );
      }
     
      notifyListeners();
    });
  }



  validateLogin(int periodId, ProjectByPidm? projectID) async {
    // String desptn = '';
    // desptn = controller.document.toDelta().isEmpty .toString();
    //jsonEncode(controller.document.toDelta().toJson());
    //"[{"insert":"Teedu\n"}]"
    //"[{"insert":"\n"}]"
  
    if(controller.document.length<2){
      descriptionisEmpty = true;
      notifyListeners();
    }else {
      descriptionisEmpty = false;
      notifyListeners();
    }
    if (formkey.currentState!.validate() && controller.document.length>1) {
      isclicked = true;
      descriptionisEmpty = false;
      notifyListeners();

      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      ProjectPost eventPost = new ProjectPost(
          id: projectID == null ? 0 : projectID.id,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
          createdBy: createBy,
          createdOn: projectID == null
              ? config.currentDateOnly()
              : projectID.createdOn,
          updatedBy: createBy,
          updatedOn: config.currentDateOnly(),
          projectDt: config.updateDateTime(mycontroller[2]
              .text), //prjdateServer.isEmpty? config.updateDateTime(mycontroller[2].text):prjdateServer,
          amount: double.parse(mycontroller[4].text),
          noofBeneficials: mycontroller[5].text,
          fprojectId: fundID, subtitle: mycontroller[1].text);
      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      if (projectID != null) {
        await callDeleteApi(projectID.id, UserDetails.token);
      }
      await fileUpload(UserDetails.token, 'uploadprojectMedia', selectedFiles);
      if(mediaURLS.isEmpty){
         Get.defaultDialog(
            title: 'Alert', 
            middleText: 'Something went wrong in file upload try again..!!');
        isclicked = false;
        notifyListeners();
        return;
      }
      if (projectID != null) {
        await updateProject(
            'InnerWheel/PutprojectMaster/${projectID.id}',  eventPost);
      } else {
        await UploadProject('InnerWheel/PostProjectmaster',  eventPost);
      }
    }
  }

  Future UploadProject(String meth,  ProjectPost eventPost) async {
    await ProjectPost.getValues(meth, UserDetails.token, eventPost)
        .then((resvalue) {
      if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
        callPdfApi(UserDetails.token, resvalue.id!, resvalue.rescode!,'InnerWheel/PostProjectMediamap',fundID);
      } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
        isclicked = true;
        notifyListeners();
        Get.defaultDialog(
            title: 'Try Again', middleText: '${resvalue.errorMsg}');
      } else {
        isclicked = true;
        notifyListeners();
        Get.defaultDialog(
            title: 'Try Again', middleText: '${resvalue.errorMsg}');
      }
    });
  }

  Future updateProject(String meth,  ProjectPost eventPost) async {
    await ProjectPost.updateValue(meth, UserDetails.token, eventPost)
        .then((resvalue) {
      if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
        callPdfApi(UserDetails.token, resvalue.id!, resvalue.rescode!,'InnerWheel/PostProjectMediamap');
      } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
        isclicked = true;
        notifyListeners();
        Get.defaultDialog(
            title: 'Try Again', middleText: '${resvalue.errorMsg}');
      } else {
        isclicked = true;
        notifyListeners();
        Get.defaultDialog(
            title: 'Try Again', middleText: '${resvalue.errorMsg}');
      }
    });
  }

// callMediaApi(ProjectPost resvalue,String token) async{
//       if(resvalue.rescode! >= 200 && resvalue.rescode! <=210 ){

//         int statusSuccess = 0;
//         // mediaURLS = [];
//     for(int i=0; i< mediaURLS.length; i++){
//       ProjectMediaDtos eventstrem = ProjectMediaDtos(
//         id:0,
//         projectId: resvalue.id,
//         mediaType: this.selectedFiles[i].path.split('/').last.toString().
//         toLowerCase().contains('pdf')?1:
//         this.selectedFiles[i].path.split('/').last.toString().
//         toLowerCase().contains('mp4')?2:3,
//         mediaUrl: mediaURLS[i],
//         isActive: true,
//         rescode: null,
//         resmeg: null,
//         // formFiles: filedata[i].fileBytes,
//         // medianame:filedata[i].fileName,
//         );
//         String meth = 'InnerWheel/PostProjectMediamap';
//         await ProjectMediaDtos.getValues(meth, token, eventstrem).
//         then((bookPDFvalue) {
//       if(bookPDFvalue.rescode! >=200 && bookPDFvalue.rescode! <= 210){
//         statusSuccess = statusSuccess + 1;
//       }
//       else {
//         // statusSuccess = statusSuccess + 1;
//       }
//         });
//     }
//     isclicked = false;
//     notifyListeners();
//      if(statusSuccess == mediaURLS.length){
//       Get.defaultDialog(
//         title: 'Alert',
//         middleText: 'Sucessfully Published..!!'
//       ).then((value) {
//         Get.back();
//       });
//      }else if(statusSuccess >0){
//        Get.defaultDialog(
//         title: 'Alert',
//         middleText: 'Partially Published..!!'
//       ).then((value) {
//         // Get.back();
//       });
//      }   else {
//        Get.defaultDialog(
//         title: 'Alert',
//         middleText: 'Something went wrong try again..!!'
//       ).then((value) {

//       });
//      }
//       }
//       else {

//       }
//     }

  /// check file upload

  // Future  fileUpload(String token)async{
  //     int statusSuccess = 0;
  //      mediaURLS = [];
  //   for(int i=0; i<this.selectedFiles.length; i++){
  //     await FileUpLoadApi.selectedFilesend(this.selectedFiles[i],token,'uploadprojectMedia').then((valueres){
  //       if(valueres.resCode!>=200 && valueres.resCode! <=210){
  //         mediaURLS.add(valueres.responceBody!);
  //         statusSuccess = statusSuccess+1;
  //       }else{
  //         isclicked = false;
  //         notifyListeners();
  //         Get.defaultDialog(
  //           title: 'Try again...!!!',
  //           middleText: '${valueres.responceBody}'
  //         ).then((value){

  //         });
  //       }

  //     });
  //   }
  //   }

  // edit codes
  mapValues(
    ProjectByPidm selectedMediaProject, List<ProjectMediaMap> media) async {
    mycontroller[0].text = selectedMediaProject.title;
    controller = getrichTextDataDtails(selectedMediaProject.description);
    mycontroller[1].text = selectedMediaProject.subTitile;
    mycontroller[2].text = config.alignDateT(selectedMediaProject.projectDt);
    mycontroller[4].text = selectedMediaProject.amount.toStringAsFixed(2);
    mycontroller[5].text = selectedMediaProject.noofBeneficials;
    await downLoadMedia(media).then((value) {
      if(selectedFiles.isNotEmpty){
        mycontroller[3].text = '  ';
        notifyListeners();
      }
    });
  }

//    Future downLoadMedia(List<ProjectMediaMap> media)async{
//     for(int i=0; i<media.length; i++){

// List<String> data  =  media[i].mediaUrl.split('/');
// log("Last word: "+data.last);

// File? fil = await   downloadFile(media[i].mediaUrl,data.last);
//   if(fil != null){
//      selectedFiles.add(fil);
//       mycontroller[3].text = '  ';
//       notifyListeners();
//   }

//     }

//     notifyListeners();

//   }

  //  Future<File?> downloadFile(String url, String fileName) async {
  //     HttpClient httpClient = new HttpClient();
  //     File? file;
  //     String filePath = '';
  //     String myUrl = '';

  //     try {
  //       myUrl = url;
  //       var request = await httpClient.getUrl(Uri.parse(myUrl));
  //       var response = await request.close();
  //       if(response.statusCode == 200) {
  //         var bytes = await consolidateHttpClientResponseBytes(response);
  //         String dir = (await getTemporaryDirectory()).path;
  //         //(await getApplicationDocumentsDirectory()).path;
  //         filePath = '$dir/$fileName';
  //         file = File(filePath);

  //      // selectedFilesz =
  //      return   await file.writeAsBytes(bytes);
  //     // return selectedFilesz;
  //       }
  //       else {
  //         return file;
  //       }
  //     }
  //     catch(ex){
  //       log("messageL: ${ex}");
  //     }

  //      return file;
  //   }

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

  void deleMedia(int ind) {
    selectedFiles.removeAt(ind);
    notifyListeners();
  }

  Future callDeleteApi(int projectID, String token) async {
    String url = 'InnerWheel/DeleteProjectMediaMap?ProjectId=$projectID';
    await ServiceDelete.callApi(url, token);
  }

//   validateUpdate(int periodId, ProjectByPidm projectID) async {
//     if (formkey.currentState!.validate()) {
//       // isclicked = true;
//       notifyListeners();

//       int? createBy = (await HelperFunctions.getCreatedBYID())!;
//       ProjectPost eventPost = new ProjectPost(
//           id: projectID.id,
//           periodId: periodId,
//           title: mycontroller[0].text,
//           description: jsonEncode(
//               controller.document.toDelta().toJson()), //mycontroller[1].text,
//           createdBy: createBy,
//           createdOn: projectID.createdOn,
//           updatedBy: createBy,
//           updatedOn: config.currentDateOnly(),
//           projectDt: config.updateDateTime(mycontroller[2].text),
//           amount: double.parse(mycontroller[4].text),
//           noofBeneficials: mycontroller[5].text);

//       Responce res = new Responce();
//       res = await GetJWTTokenS.callApi();
// //await fileUpload(res.responceBody!);
//       String meth = '';
//     }
//   }

  testmethod() {
    config.updateDateTime(mycontroller[2].text);
  }

  refreshafterUpdate() async {
    Get.offAllNamed(RoutesName.dashboard);
  }

  void removeFiles(int index) {
    this.selectedFiles.removeAt(index);
    notifyListeners();
  }

  // new changes

   void getFiels(BuildContext context) async {
  await  sheetbottom(context,openGalary,openFiles);
  }

   openGalary()async{
   await selectFiles(MediaTypes.Photo);
    selectedFiles.isNotEmpty?mycontroller[3].text = '  ' : mycontroller[3].text = '';
     Get.back();
     notifyListeners();
  }

 openFiles()async{
   await selectFiles(MediaTypes.Files);
    selectedFiles.isNotEmpty?mycontroller[3].text = '  ' : mycontroller[3].text = '';
     Get.back();
     notifyListeners();
  }

  // edit

  SendNotifications(int projID) async {
    //NotifyModel notifymsg
    isclickednotify = true;
    notifyListeners();
    NotifyModel notify = new NotifyModel(
        msg:
            'Open the club app and view the recent updates on projects..!!', //notifymsg.msg,
        title: 'New Project created..!!', //notifymsg.title,
        to: 'innerwheel');

    await SendNotifiactions.getGlobalData(notify, projID, 'project')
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

  //! *** came from fund  ***
  int  fundID = 0;
  funcTOProject(FundByPidm fund) async {
    mycontroller[0].text = fund.title;
    controller = getrichTextDataDtails(fund.description);
    mycontroller[2].text = config.alignDateT(fund.projectDt);
    mycontroller[4].text = fund.projectValue.toStringAsFixed(2);
    fundID = fund.id;
    notifyListeners();
  }


  // ! *** DELETE FUNCTIONS
bool delebtn = false;
 void deleteprojectApi(int projectID)async{
  delebtn = true;
  notifyListeners();
      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
    String url = 'InnerWheel/DeleteProjectmaster/$projectID';
    await ServiceDelete.callApi(url, UserDetails.token).then((value){
       delebtn = false;
       Get.back();
    });
  }
}

class FundProjectData {}
