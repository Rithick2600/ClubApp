// ignore_for_file: unnecessary_new, unnecessary_this, prefer_interpolation_to_compose_strings, unnecessary_null_comparison
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Controllers/Common/FileHandlings.dart';
import 'package:clubapp/Models/ServiceModels/PostModels/EventPost.dart';
import 'package:clubapp/Widgets/OpenFileMediaOpt.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:clubapp/Widgets/photo_Network_page.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../../Constant/Configuration.dart';
import '../../Constant/RoutesNames.dart';
import '../../Models/ServiceModels/EventModel/GetEventModel.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/NotificationApi.dart';
import '../../Models/ServiceModels/NotificationsModel.dart/Notifications.dart';
import '../../Models/ServiceModels/ResPonceModel.dart';
import '../../Pages/MediaPage/Screens/MediaPage.dart';
import '../../Service/FileUpload2.dart';
import '../../Service/GetJWTToken.dart';
import '../../Service/ServiceDelete.dart';

class EventCrtCon extends ChangeNotifier {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<TextEditingController> mycontroller =
      List.generate(20, (i) => TextEditingController());
  FocusNode editorFocusNode = FocusNode();
  List<File> files = [];
  Config config = new Config();

  bool isclicked = false;

  List<String> values = [];
  List<String> mediaUrls = [];
  FocusNode focusNode = FocusNode();
  // List<FilesData> filedata = [];

  String eventdateServer = '';
  String lastregdateServer = '';

  QuillController controller = QuillController.basic();

  bool isclickednotify = false;

  onDelete(index) {
    values.removeAt(index);
    notifyListeners();
  }

  gotoviePage(EventsMediaMap index) {
    if (index.mediaType == 1) {
      Get.to(() => PDFViewerFromUrl(
            url: index.mediaUrl,
            appbarreq: true,
            title: 'Events',
          ));
    } else if (index.mediaType == 3) {
      List<String> data = [];
      for (int i = 0; i < selectedList!.eventsMediaMaps.length; i++) {
        if (selectedList!.eventsMediaMaps[i].mediaType == 3) {
          data.add(selectedList!.eventsMediaMaps[i].mediaUrl);
        }
      }
      Get.to(() => PhotoNetworkPage(index.mediaUrl, data));
    }
  }

  gotoMedia(List<MediaFiles> listData) {
    // TODO: implement gotoMedia

    Get.to(() => MediaPage(
          titles: 'Media Page',
          urls: listData,
        ));
  }

  resetAll() {
    formkey = GlobalKey<FormState>();
    mycontroller = List.generate(20, (i) => TextEditingController());
    files = [];
    values = [];
    focusNode = FocusNode();
    isclicked = false;
    // filedata = [];
    eventdateServer = '';
    lastregdateServer = '';
    mediaUrls = [];
    controller = QuillController.basic();
    isclickednotify = false;
    editorFocusNode = FocusNode();
    delebtn = false;
    mycontroller[5].text = 'https://';
    notifyListeners();
  }

  getFiels(BuildContext context) async {
    await sheetbottom(context, openGalary, openFiles);
  }

  openGalary() async {
    await selectFiles(MediaTypes.Photo);
    files.isNotEmpty
        ? mycontroller[11].text = '  '
        : mycontroller[11].text = '';
    print('openGalary::' + files[0].toString());

    Get.back();
    notifyListeners();
  }

  openFiles() async {
    await selectFiles(MediaTypes.Files);
    files.isNotEmpty
        ? mycontroller[11].text = '  '
        : mycontroller[11].text = '';
    print('openFiles::' + files[0].toString());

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

  String addressfunc() {
    return "${mycontroller[6].text},${mycontroller[7].text},${mycontroller[8].text},${mycontroller[9].text},${mycontroller[10].text}";
  }

  validateLogin(int periodId) async {
    if (formkey.currentState!.validate()) {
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
      EventPost eventPost = new EventPost(
          id: 0,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
          eventTs:config.combaineDate2(
                  mycontroller[2].text,
                  mycontroller[3].text.trim().isEmpty
                      ? '00:00'
                      : config.onlytimeFormat24(mycontroller[3].text)),
          eventEndTs:  mycontroller[7].text.isEmpty || mycontroller[7].text == null
              ? null
              : config.combaineDate2(mycontroller[7].text,
              config.onlytimeFormat24(mycontroller[8].text)),
          // config.combaineDate2(mycontroller[2].text, mycontroller[3].text.isEmpty?'00:00:00':mycontroller[3].text),
          //eventdateServer,
          // config.serverFomDateTime(mycontroller[2].text, mycontroller[3].text),
          eventVenue: mycontroller[6].text, //addressfunc(),
          eventUrl: mycontroller[5].text,
          lastDtToReg: lastregdateServer,
          // config.serverFomDate(mycontroller[4].text),
          createdBy: createBy,
          createdOn: config.currentDateOnly(),
          updatedBy: createBy,
          updatedOn: config.currentDateOnly());
      isclicked = true;
      notifyListeners();
      // Responce res = new Responce();
      // res = await GetJWTTokenS.callApi();
      await fileUpload(UserDetails.token);
      String meth = 'InnerWheel/Postevents';
      await EventPost.getValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApi(resvalue, UserDetails.token);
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

  callMediaApiUpdate(EventPost resvalue, String token,
      List<EventsMediaMap> exisitingMediaMaps) async {
    EventsMediaDtos? eventstrem;
    int statusSuccess2 = 0;

    if (exisitingMediaMaps.isNotEmpty && exisitingMediaMaps != null) {
      for (int i = 0; i < exisitingMediaMaps.length; i++) {
        eventstrem = EventsMediaDtos(
          eventsId: resvalue.id,
          mediaType: exisitingMediaMaps[i].mediaType,
          mediaUrl: exisitingMediaMaps[i].mediaUrl,
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: filedata[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        print(
            '${exisitingMediaMaps[i].id},${exisitingMediaMaps[i].mediaType},${exisitingMediaMaps[i].mediaUrl},');
        String meth = 'InnerWheel/PostEventMediaMap';
        await EventsMediaDtos.getValues(meth, token, eventstrem)
            .then((bookPDFvalue) {
          print('stcode11:' + bookPDFvalue.rescode!.toString());
          if (bookPDFvalue.rescode! >= 200 && bookPDFvalue.rescode! <= 210) {
            statusSuccess2 = statusSuccess2 + 1;
          }
        });
      }
    }
    if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
      print('test33:' + statusSuccess2.toString());
      //
      //
      int statusSuccess = 0;
      for (int i = 0; i < mediaUrls.length; i++) {
        eventstrem = EventsMediaDtos(
          eventsId: resvalue.id,
          mediaType: this
                  .files[i]
                  .path
                  .split('/')
                  .last
                  .toString()
                  .toLowerCase()
                  .contains('pdf')
              ? 1
              : 3,
          mediaUrl: mediaUrls[i],
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: filedata[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        String meth = 'InnerWheel/PostEventMediaMap';
        await EventsMediaDtos.getValues(meth, token, eventstrem)
            .then((bookPDFvalue) {
          if (bookPDFvalue.rescode! >= 200 && bookPDFvalue.rescode! <= 210) {
            statusSuccess = statusSuccess + 1;
          }
        });
      }

      isclicked = false;
      notifyListeners();

      if (statusSuccess == mediaUrls.length &&
          exisitingMediaMaps.length == statusSuccess2) {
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

  callMediaApi(EventPost resvalue, String token) async {
    if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
      int statusSuccess = 0;
      for (int i = 0; i < mediaUrls.length; i++) {
        EventsMediaDtos eventstrem = EventsMediaDtos(
          eventsId: resvalue.id,
          mediaType: this
                  .files[i]
                  .path
                  .split('/')
                  .last
                  .toString()
                  .toLowerCase()
                  .contains('pdf')
              ? 1
              : 3,
          mediaUrl: mediaUrls[i],
          isActive: true,
          rescode: null,
          resmeg: null,
          // formFiles: filedata[i].fileBytes,
          // medianame:filedata[i].fileName,
        );
        String meth = 'InnerWheel/PostEventMediaMap';
        await EventsMediaDtos.getValues(meth, token, eventstrem)
            .then((bookPDFvalue) {
          if (bookPDFvalue.rescode! >= 200 && bookPDFvalue.rescode! <= 210) {
            statusSuccess = statusSuccess + 1;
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
    mediaUrls.clear();
    for (int i = 0; i < this.files.length; i++) {
      await FileUpLoadApi.filesend(this.files[i], token, 'uploadEVentMedia')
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

  void showDate(BuildContext context, int cont, [DateTime? date]) {
    showDatePicker(
            context: context,
            initialDate: DateTime.now(), //DateTime.now(),
            firstDate: DateTime.now(), //DateTime(1990),
            lastDate: date == null ? DateTime(2050) : date)
        .then((value) {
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
          eventdateServer =
              "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
        } else if (cont == 4) {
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
  void showTime(BuildContext context, int cont) async {
    showTimePicker(context: context, initialTime: TimeOfDay.now())
        .then((value) {
      _timeOfDay = value!;

      mycontroller[cont].text = _timeOfDay.format(context).toString();
      print("mycontroller::" + mycontroller[cont].text.toString());
    });
  }

  EventPostView? selectedList;

  List<String> networkImg = [];

  void mapValues(
    EventPostView selectedList2,
  ) async {
    // mediaUrls=[];
    mycontroller[0].text = selectedList2.title;
    mycontroller[2].text = config.getDateOnly(selectedList2.eventTs);
    mycontroller[3].text = config.getTimeOnly(selectedList2.eventTs);
    print('test:' + selectedList2.eventEndTs);
    mycontroller[7].text = selectedList2.eventEndTs.isNotEmpty
        ? config.getDateOnly(selectedList2.eventEndTs)
        : '';
    mycontroller[8].text = selectedList2.eventEndTs.isNotEmpty
        ? config.getTimeOnly(selectedList2.eventEndTs)
        : '';
    mycontroller[4].text = config.alignDateT(selectedList2.lastDtToReg);
    mycontroller[5].text = selectedList2.eventUrl;
    mycontroller[6].text = selectedList2.eventVenue;
    controller = getrichTextDataDtails(selectedList2.description);
    // await downLoadMedia(selectedList2.eventsMediaMaps);
    selectedList = selectedList2;
    notifyListeners();
  }

// loadMedia(List<EventsMediaMap> eventsMediaMaps){
// networkImg.
// }

  Future downLoadMedia(List<EventsMediaMap> media) async {
    for (int i = 0; i < media.length; i++) {
      print('test2::' + media[i].mediaUrl);

      List<String> data = media[i].mediaUrl.split('/');
      log("Last word: " + data.last);
      File? fil = await downloadFile(media[i].mediaUrl, data.last);
      log("Last word2: " + fil.toString());

      files.add(fil!);
      if (files.isNotEmpty) {
        mycontroller[11].text = '   ';
        notifyListeners();
      }
    }
    notifyListeners();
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

  // download files

  Future<File?> downloadFile(String url, String fileName) async {
    HttpClient httpClient = new HttpClient();
    File file;
    String filePath = '';
    String myUrl = '';
    File? filesz;

    try {
      myUrl = url;
      var request = await httpClient.getUrl(Uri.parse(myUrl));
      var response = await request.close();

      if (response.statusCode == 200) {
        log("stcode media1:${response.statusCode}");
        log("stcode media2:${response}");

        var bytes = await consolidateHttpClientResponseBytes(response);
        log("stcode media3:${bytes}");

        String dir = (await getTemporaryDirectory()).path;

        //(await getApplicationDocumentsDirectory()).path;
        filePath = '$dir/$fileName';
        file = File(filePath);
        log("stcode media: ${file}");

        // filesz =
        return await file.writeAsBytes(bytes);
        // return filesz;
      } else {
        return filesz;
      }
    } catch (ex) {
      log("messageL: ${ex}");
      filePath = 'Can not fetch url';
    }

    return filesz;
  }

  void deleteFile(int ind) {
    files.removeAt(ind);
    notifyListeners();
  }

  // Event Edit

  // InnerWheel/DeleteEventMEdiaMap?EVentId=1004

  Future callDeleteApi(int eventID, String token) async {
    String url = 'InnerWheel/DeleteEventMEdiaMap?EVentId=$eventID';
    await ServiceDelete.callApi(url, token);
  }

  validateUpdate(int periodId, EventPostView slctPost,
      List<EventsMediaMap> exisitingMediaMaps) async {
    print("test22" + exisitingMediaMaps.length.toString());
    if (exisitingMediaMaps == null || exisitingMediaMaps.isEmpty) {
      exisitingMediaMaps = [];
    } else {
      mycontroller[11].text = '  ';
    }
    if (formkey.currentState!.validate()) {
      String data = '';
      for (int i = 0; i < values.length; i++) {
        if (i == values.length - 1) {
          data = data + values[i];
        } else {
          data = data + values[i] + ',';
        }
      }
      print("test22" + mycontroller[3].text.toString());
      print("test22" + mycontroller[8].text.toString());

      log(data.toString());
      int? createBy = (await HelperFunctions.getCreatedBYID())!;
      print('test');

      EventPost eventPost = new EventPost(
          id: slctPost.id,
          periodId: periodId,
          title: mycontroller[0].text.toString().trim(),
          description: jsonEncode(
              controller.document.toDelta().toJson()), //mycontroller[1].text,
         eventTs:config.combaineDate2(
                  mycontroller[2].text,
                  mycontroller[3].text.trim().isEmpty
                      ? '00:00'
                      : config.onlytimeFormat24(mycontroller[3].text)),
          eventEndTs:  mycontroller[7].text.isEmpty || mycontroller[7].text == null
              ? null
              : config.combaineDate2(mycontroller[7].text,
              config.onlytimeFormat24(mycontroller[8].text)),
          // config.combaineDate(mycontroller[2].text, mycontroller[3].text.isEmpty?'00:00:00':mycontroller[3].text),
          // config.serverFomDateTime(mycontroller[2].text, mycontroller[3].text),
          eventVenue: mycontroller[6].text, //addressfunc(),
          eventUrl: mycontroller[5].text,
          lastDtToReg: config.updateDateTime(mycontroller[4].text),
          //lastregdateServer,
          // config.updateDateTime(); config.serverFomDate(mycontroller[4].text),
          createdBy: createBy,
          createdOn: slctPost.createdOn,
          updatedBy: createBy,
          updatedOn: config.currentDateOnly());
      isclicked = true;
      notifyListeners();
      // Responce res = new Responce();
      print('test3');

      // res = await GetJWTTokenS.callApi();
      callDeleteApi(slctPost.id, UserDetails.token);
      await fileUpload(UserDetails.token);
      print('test2');

      String meth = 'InnerWheel/PutEvents/id?id=${slctPost.id}';
      await EventPost.updateValues(meth, UserDetails.token, eventPost)
          .then((resvalue) {
        if (resvalue.rescode! >= 200 && resvalue.rescode! <= 210) {
          callMediaApiUpdate(resvalue,UserDetails.token, exisitingMediaMaps);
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

  void removeFiles(int index) {
    this.files.removeAt(index);
    notifyListeners();
  }

  void removeFilesExis(int index) {
    this.selectedList!.eventsMediaMaps.removeAt(index);
    notifyListeners();
  }

  // Notifications

  SendNotifications(int eventID) async {
    //NotifyModel notifymsg
    isclickednotify = true;
    notifyListeners();
    NotifyModel notify = new NotifyModel(
        msg:
            'Open the club app and view the recent updates on events..!!', //notifymsg.msg,
        title: 'New Event created..!!', //notifymsg.title,
        to: 'innerwheel');

    await SendNotifiactions.getGlobalData(notify, eventID, 'event')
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
  void deleteEventApi(int projectID) async {
    delebtn = true;
    notifyListeners();
    // Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
    String url = 'InnerWheel/DeleteEventmaster/$projectID';
    await ServiceDelete.callApi(url, UserDetails.token).then((value) {
      delebtn = false;
      Get.back();
    });
  }
}
