// ignore_for_file: prefer_const_constructors, unnecessary_new, unnecessary_this
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/FileHandlings.dart';
import 'package:clubapp/Service/ServiceDelete.dart';
import 'package:clubapp/Widgets/OpenFileMediaOpt.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../../Constant/Helper.dart';
import '../../Constant/RoutesNames.dart';
import '../../Models/ServiceModels/FundModel/FundModel.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/NotificationApi.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/Notifications.dart';
import '../../Models/ServiceModels/PostModels/FundRaisePost.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Service/FileUpload2.dart';
import '../../Service/GetJWTToken.dart';

class FundRaisCrtCon extends ChangeNotifier {
  Config config = Config();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  List<File> files = [];
  bool isclicked = false;
  bool isclickeddelete = false;

  //  List<FilesData> filedata = [];
  String prjdateServer = '';
  FocusNode editorFocusNode = FocusNode();
  List<String> mediaUrls = [];
  QuillController controller = QuillController.basic();
  bool descriptionisEmpty = false;
  bool isclickednotify = false;
  resetAll() {
    editorFocusNode = FocusNode();
    controller = QuillController.basic();
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    files = [];
    mediaUrls = [];
    prjdateServer = '';
    isclicked = false;
    isclickednotify = false;
    isclickeddelete = false;
    descriptionisEmpty = false;
    notifyListeners();
  }

  onDelete(index) {
    // values.removeAt(index);
    notifyListeners();
  } //

  // getFiels(BuildContext context) async{

  // FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: false,
  // type: FileType.custom,  allowedExtensions: ['png','jpg','jpeg','webp']);
  //                 if (result != null) {
  //                   List<File> files = result.paths.map((paths) => File(paths!)).toList();
  //                     this.files  = [];
  // int filemore8mb = 0;
  // notifyListeners();
  //  for(int i=0; i<files.length; i++){
  // if(files[i].path.contains('.mp4')){
  // String data = await config.getFileSize(files[i].path,0);
  //   if(data.toLowerCase().contains("gb") ){
  //     // Get.defaultDialog(
  //     //   title: 'Alert',
  //     //   middleText: 'File should be lesser than 7 mb'
  //     // );
  //     // return;
  //     filemore8mb = filemore8mb + 1;

  //   }else if(data.toLowerCase().contains("mb")){
  //       int gb = int.parse(data.replaceAll(" MB", ""));
  //       if(gb>8){
  //          filemore8mb = filemore8mb + 1;

  //     //     return;
  //       }else{
  //         this.files.add(files[i]) ;
  //       }
  //   }
  // log("mb: ${data}");
  // }else{
  //    this.files.add(files[i]) ;
  // }
  //  }
  //  if( filemore8mb >0){
  //        Get.defaultDialog(
  //       title: 'Alert',
  //       middleText: '$filemore8mb files more than 7 mb files should be lesser than 7 mb'
  //     );
  //  }
  //    this.files  =  files;

  //    mycontroller[4].text = '  ';
  //    notifyListeners();
  // } else {

  //   }
  //}

  getFiels(BuildContext context) async {
    await sheetbottom(context, openGalary, openFiles);
  }

  openGalary() async {
    await selectFiles(MediaTypes.Photo);
    files.isNotEmpty ? mycontroller[4].text = '  ' : mycontroller[4].text = '';
    Get.back();
    notifyListeners();
  }

  openFiles() async {
    await selectFiles(MediaTypes.Files);
    files.isNotEmpty ? mycontroller[4].text = '  ' : mycontroller[4].text = '';
    Get.back();
    notifyListeners();
  }

  Future<void> selectFiles(MediaTypes type) async {
    List<File> filesList = [];
    var selectedTytpe = type.name;
    switch (selectedTytpe) {
      case 'Photo':
        filesList = await selectINPhotos();
        files.addAll(filesList);
        break;
      case 'Files':
        filesList = await selectINFiles();
        files.addAll(filesList);
        break;
      case 'Camera':
        //filesList =   await selectINPhotos();
        break;
    }
    //  Get.back();
  }

  Future<List<File>> selectINPhotos() async {
    List<File> filesList = [];
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.media,
      // allowedExtensions: ['png','jpg','jpeg','webp','pdf'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      filesList = files;
    }
    return filesList;
  }

  Future<List<File>> selectINFiles() async {
    List<File> filesList = [];
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp', 'pdf', 'mp4'],
    );
    if (result != null) {
      List<File> files = result.paths.map((paths) => File(paths!)).toList();
      filesList = files;
    }
    return filesList;
  }

  void removeFiles(int index) {
    this.files.removeAt(index);
    notifyListeners();
  }

  String getrichTextData(String controller) {
    if (!controller.contains("[{")) {
      return controller;
    }
    var data = jsonDecode(controller);
    QuillController contro = QuillController(
        document: Document.fromJson(data),
        selection: TextSelection.collapsed(offset: 0));

    return contro.document.toPlainText();
  }

  QuillController? getrichTextDataDtails(String json) {
    if (!json.contains("[{")) {
      return null;
    }
    var myJSON = jsonDecode(json);
    QuillController controll = QuillController(
        document: Document.fromJson(myJSON),
        selection: TextSelection.collapsed(offset: 0));

    return controll;
  }

  void showDate(BuildContext context, int cont) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1920),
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
        prjdateServer =
            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
      } else {
        Get.defaultDialog(
            title: 'Alert', middleText: 'choosed Year not match..!!');
      }
      notifyListeners();
    });
  }

  validateLogin(int periodId) async {
    if (controller.document.length < 2) {
      descriptionisEmpty = true;
      notifyListeners();
    } else {
      descriptionisEmpty = false;
      notifyListeners();
    }
    if (formkey.currentState!.validate() && controller.document.length > 1) {
      isclicked = true;
      descriptionisEmpty = false;
      notifyListeners();
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      FundRaisPost eventPost = new FundRaisPost(
          id: 0,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
          projectValue: double.parse(mycontroller[2].text),
          createdBy: createBy,
          createdOn: config.currentDateOnly(),
          updatedBy: createBy,
          updatedOn: config.currentDateOnly(),
          projectDt: prjdateServer,
          websiteID: mycontroller[5].text.toString());

      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await fileUpload(UserDetails.token);
      String meth = 'InnerWheel/PostFProjectmaster';
      await FundRaisPost.getValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApi(resvalue, UserDetails.token);
        //        isclicked = false;
        //     notifyListeners();
        //  Get.defaultDialog(
        //             title: 'Success',
        //             middleText: 'Sucessfully created..!!'
        //           ).then((value) {
        //             Get.back();
        //           });
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        }
      });
    }
  }

  callMediaApi(FundRaisPost resvalue, String token) async {
    if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
      int statusSuccess = 0;
      for (int i = 0; i < mediaUrls.length; i++) {
        FundMediaDtos eventstrem = FundMediaDtos(
          id: 0,
          projectId: resvalue.id,
          mediaType: 3,
          mediaUrl: mediaUrls[i],
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: mediaUrls[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        String meth = 'InnerWheel/PostFProjectMediamap';
        await FundMediaDtos.getValues(meth, token, eventstrem)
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
    mediaUrls = [];
    for (int i = 0; i < this.files.length; i++) {
      await FileUpLoadApi.filesend(this.files[i], token, 'uploadFprojectMedia')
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

  void mapValues(FundByPidm selectedFunP) async {
    mycontroller[0].text = selectedFunP.title;
    mycontroller[2].text = selectedFunP.projectValue.toStringAsFixed(2);
    mycontroller[3].text = config.alignDateT(selectedFunP.projectDt);
    mycontroller[5].text=selectedFunP.websiteID.toString();
    controller = getrichdesDtails(selectedFunP.description);
    await downLoadMedia(selectedFunP.media_Url);
    notifyListeners();
  }

  // download files

  Future downLoadMedia(String media) async {
    List<String> data = media.split('/');
    log("Last word: " + data.last);

    File? fil = await downloadFile(media, data.last);
    if (fil != null) {
      files.add(fil);
      notifyListeners();
    }

    notifyListeners();
  }

  Future<File?> downloadFile(String url, String fileName) async {
    HttpClient httpClient = new HttpClient();
    File? file;
    String filePath = '';
    String myUrl = '';

    try {
      myUrl = url;
      var request = await httpClient.getUrl(Uri.parse(myUrl));
      var response = await request.close();
      if (response.statusCode == 200) {
        var bytes = await consolidateHttpClientResponseBytes(response);
        String dir = (await getTemporaryDirectory()).path;
        //(await getApplicationDocumentsDirectory()).path;
        filePath = '$dir/$fileName';
        file = File(filePath);

        // filesz =
        return await file.writeAsBytes(bytes);
        // return filesz;
      } else {
        return file;
      }
    } catch (ex) {
      log("messageL: ${ex}");
    }

    return file;
  }

  QuillController getrichdesDtails(String json) {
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

  // edit

  validateUpdate(int periodId, FundByPidm selectFP) async {
    if (controller.document.length < 2) {
      descriptionisEmpty = true;
      notifyListeners();
    } else {
      descriptionisEmpty = false;
      notifyListeners();
    }
    if (formkey.currentState!.validate() && controller.document.length > 1) {
      isclicked = true;
      notifyListeners();
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      FundRaisPost eventPost = new FundRaisPost(
          id: selectFP.id,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
          projectValue: double.parse(mycontroller[2].text),
          createdBy: createBy,
          createdOn: selectFP.createdOn,
          updatedBy: createBy,
          updatedOn: config.currentDateOnly(),
          websiteID: mycontroller[5].text.toString(),
          projectDt: config.updateDateTime(mycontroller[3].text));

      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await callDeleteApi(selectFP.id, UserDetails.token);
      await fileUpload(UserDetails.token);
      String meth = 'InnerWheel/PutFprojectMaster/${selectFP.id}';
      await FundRaisPost.updateValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApi(resvalue, UserDetails.token);
//     isclicked = false;
//     notifyListeners();
//     Get.defaultDialog(
//             title: 'Success',
//             middleText: 'Sucessfully created..!!'
//           ).then((value) {
//             Get.back();
//           });
        } else if (resvalue.rescode! >= 400 && resvalue.rescode! <= 410) {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        } else {
          isclicked = false;
          notifyListeners();
          Get.defaultDialog(
              title: 'Try Again', middleText: '${resvalue.errorMsg}');
        }
      });
    }
  }

  Future callDeleteApi(int projectID, String token) async {
    String url = 'InnerWheel/DeleteFProjectMediaMap?FProjectId=$projectID';
    await ServiceDelete.callApi(url, token);
  }

  refreshafterUpdate() async {
    Get.offAllNamed(RoutesName.dashboard);
  }

// notifications

  SendNotifications(int fundID) async {
    //NotifyModel notifymsg
    isclickednotify = true;
    notifyListeners();
    NotifyModel notify = new NotifyModel(
        msg:
            'Open the club app and view the recent updates on funds..!!', //notifymsg.msg,
        title: 'New Funds created..!!', //notifymsg.title,
        to: 'innerwheel');

    await SendNotifiactions.getGlobalData(notify, fundID, 'Fund').then((value) {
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

  void deleteFundApi(int fProjectID) async {
    isclickeddelete = true;
    notifyListeners();
    // Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String url = 'InnerWheel/DeleteFProjectmaster/$fProjectID';
    await ServiceDelete.callApi(url, UserDetails.token).then((value) {
      isclickeddelete = false;
      Get.back();
    });
  }
}
