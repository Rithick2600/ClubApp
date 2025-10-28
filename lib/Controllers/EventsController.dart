// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Models/ServiceModels/EventModel/EventPostView.dart';
import 'package:clubapp/Models/ServiceModels/EventModel/GetEventModel.dart';
import 'package:clubapp/Pages/MediaPage/Screens/MediaPage.dart';
import 'package:clubapp/Widgets/URlPDF.dart';
import 'package:clubapp/Widgets/photo_Network_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import '../Constant/Configuration.dart';
import '../Constant/UserDetails.dart';
import '../Pages/Event/Screens/EventDetails.dart';

class EventControler extends ChangeNotifier {
  TextEditingController editYourComment = TextEditingController();
  TextEditingController searchTxtCont = new TextEditingController();
  TextEditingController searchTxtContClosed = new TextEditingController();

  Config config = new Config();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  List<EventPostView> eventlist = [];
  List<EventPostView> filtereventlist = [];
  List<EventPostView> eventlistClosed = [];
  List<EventPostView> filtereventlistClosed = [];
  EventPostView? selectedList;
  bool apiCalled = false;

  String openEvent = '';
  String closedEvent = '';

  // String selectedPDFUrl = 'http://192.168.0.162:1995/events/Final_Notice_MTS2023_30062023.pdf';
  int selectedMedia = 0;

  EventsMediaMap? selectedMediaMap;
  void restetAll() {
    editYourComment = TextEditingController();
    searchTxtCont = new TextEditingController();
    config = new Config();
    formkey = GlobalKey<FormState>();
    eventlist = [];
    filtereventlist = [];
    selectedList = null;
    apiCalled = false;
    eventlistClosed = [];
    filtereventlistClosed = [];
    openEvent = '';
    closedEvent = '';
    notifyListeners();
    callEventApi();
  }

  Future swipeRefreshIndiactor() async {
    restetAll();
  }

  // calleventapi

  callEventApi() async {
    String meth =
        'InnerWheel/GEtallEventmaster?PeriodId=${UserDetails.periodID}&MemberId=${UserDetails.memberId}';
    await AllEvenGetApi.getValues(meth).then((value) async {
      apiCalled = true;
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          //  eventlist =   value.Projectlist!;
          // filtereventlist = eventlist;
          await mapEvents(value.Projectlist!);
          if (value.Projectlist!.first.eventsMediaMaps.isNotEmpty) {
            selectedMediaMap = value.Projectlist!.first.eventsMediaMaps.first;
          }
          notifyListeners();
        } else {
          openEvent = "Something went wrong try again...!!";
          closedEvent = "Something went wrong try again...!!";
          Get.defaultDialog(title: "Alert", middleText: 'No data found')
              .then((value) => Get.back());
        }
      } else {
        openEvent = "Something went wrong try again...!!";
        closedEvent = "Something went wrong try again...!!";
        Get.defaultDialog(title: "Alert", middleText: 'Server not responding try after some time..!!')
            .then((value) => Get.back());
      }
    });
    notifyListeners();
  }

  Future mapEvents(List<EventPostView> eventlistdata) async {
    for (int i = 0; i < eventlistdata.length; i++) {
      if(eventlistdata[i].eventUrl.length <= 8){
eventlistdata[i].eventUrl='';
      }
      if (eventlistdata[i].status == "CLOSED") {
        eventlistClosed.add(eventlistdata[i]);
      } else {
        eventlist.add(eventlistdata[i]);
      }
    }
    filtereventlist = eventlist;
    filtereventlistClosed = eventlistClosed;
    notifyListeners();
  }

  filterOpen(String v){
     if (v.isNotEmpty) {
         filtereventlist = eventlist
          .where((e) =>
              e.title .toLowerCase().contains(v.toLowerCase()) ||
              e.description .toLowerCase().contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
         filtereventlist = eventlist;

      notifyListeners();
    }
  }


  filterClosed(String v){
       if (v.isNotEmpty) {
    filtereventlistClosed = eventlistClosed
          .where((e) =>
              e.title .toLowerCase().contains(v.toLowerCase()) ||
              e.description .toLowerCase().contains(v.toLowerCase()))
          .toList();
             notifyListeners();
    } else if (v.isEmpty) {
        filtereventlistClosed = eventlistClosed;

      notifyListeners();
    }     
  }

  detialsPage(EventPostView selected) async {
    Get.to(() => EventsDetailsPage(titles: 'Events'))!.then((value) {
      eventlist.clear();
      filtereventlist.clear();
      eventlistClosed.clear();
      filtereventlistClosed.clear();
      selectedList = null;
      callEventApi();
    });
    // print(selectedList!.eventsMediaMaps[0].mediaUrl.toString());
    selectedList = selected;
    if (selectedList!.eventsMediaMaps.isNotEmpty) {
      selectedMedia = 0;
    }
    notifyListeners();
    Future.delayed(Duration(seconds: 3), () {
      postEventview();
    });
  }

  viewDetailsPageByNoti(int eventId) async {
    String meth =
        'InnerWheel/GetEventsbyId?eventId=$eventId&MemberId=${UserDetails.memberId}';
    await AllEvenGetApi.getValues(meth).then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          eventlist = value.Projectlist!;
          filtereventlist = eventlist;
          if (eventlist.first.eventsMediaMaps.isNotEmpty) {
            selectedMediaMap = eventlist.first.eventsMediaMaps.first;
          }
          await detialsPage(eventlist[0]);
          notifyListeners();
        } else {
          Get.defaultDialog(title: "Alert", middleText: 'No data found')
              .then((value) => Get.back());
        }
      } else {
        Get.defaultDialog(title: "Alert", middleText: 'Server not responding try after some time..!!')
            .then((value) => Get.back());
      }
    });
  }

  ///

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

  selectMedia(int index) {
    selectedMedia = index;
    notifyListeners();
    for (int i = 0; i < selectedList!.eventsMediaMaps.length; i++) {
      if (index == i) {
        selectedList!.eventsMediaMaps[index].isSelected = 1;
      } else {
        selectedList!.eventsMediaMaps[i].isSelected = 0;
      }
    }
    notifyListeners();
  }

  selectMedia2(EventsMediaMap index) async {
    //     selectedMediaMap = null;
    //  notifyListeners();

    //     EventsMediaMap index2 = new EventsMediaMap(
    //       id: 1, eventsId: 1, mediaType: 2,
    //        mediaUrl: '', isActive: false);
    //        selectedMediaMap = index2;
    // selectedMediaMap!.mediaType = 2;
    // selectedMediaMap!.mediaUrl = '';
    selectedMediaMap = index;
    //  selectedPDFUrl = '';
    notifyListeners();
    // selectedPDFUrl = selectedMediaMap!.mediaUrl;
    // notifyListeners();
    for (int i = 0; i < selectedList!.eventsMediaMaps.length; i++) {
      if (index.id == selectedList!.eventsMediaMaps[i].id) {
        selectedList!.eventsMediaMaps[i].isSelected = 1;
        selectedMediaMap = selectedList!.eventsMediaMaps[i];
      } else {
        selectedList!.eventsMediaMaps[i].isSelected = 0;
      }
    }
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

  Future postEventview() async {
    EventViewPost postv = EventViewPost(
        id: 0,
        eventId: selectedList!.id,
        memberId: UserDetails.memberId,
        likedOn: config.currentDateTimeWithTS());

    String meth = 'InnerWheel/PostEventLikes';
    await EventViewPost.getValues(meth, postv).then((value) {});
  }

  gotoMedia(List<MediaFiles> listData) {
    // TODO: implement gotoMedia

    Get.to(() => MediaPage(
          titles: 'Media Page',
          urls: listData,
        ));
  }

  String sharetext(EventPostView data) {
    return 'Title\n${data.title}\n\nEvent Date\n${config.alignDateT(data.eventTs)}\n\nLast Date To Register\n${config.alignDateT(data.lastDtToReg)}\n\nLink\n${data.eventUrl}\n\nVenue\n${data.eventVenue}';
  }
  String sharetextLink(EventPostView data) {
    return 'Title\n${data.title}\n\nEvent Date\n${config.alignDateT(data.eventTs)}\n\nLast Date To Register\n${config.alignDateT(data.lastDtToReg)}\n\nVenue\n${data.eventVenue}';
  }
}
