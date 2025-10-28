// To parse this JSON data, do
//
//     final eventPostView = eventPostViewFromJson(jsonString);

// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class AllEvenGetApi {
  List<EventPostView>? Projectlist;
  String? errorMsg;
  int? stcode;
  AllEvenGetApi(
      {required this.Projectlist,
      required this.errorMsg,
      required this.stcode});

  static Future<AllEvenGetApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return AllEvenGetApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory AllEvenGetApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<EventPostView> dataList =
          list.map((data) => EventPostView.fromJson(data)).toList();

      if (dataList.isEmpty) {
        return AllEvenGetApi(
            Projectlist: null, stcode: code, errorMsg: 'No data found..!!');
      } else {
        return AllEvenGetApi(
            Projectlist: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return AllEvenGetApi(Projectlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class EventPostView {
  int id;
  int periodId;
  String title;
  String description;
  String eventVenue;
  String eventUrl;
  String eventTs;
  String eventEndTs;
  int createdBy;
  String createdOn;
  int updatedBy;
  String updatedOn;
  String lastDtToReg;
  int eventLikecount;
  String createdByName;
  bool eventviewd;
  String status;
  List<EventsMediaMap> eventsMediaMaps;

  EventPostView(
      {required this.id,
      required this.periodId,
      required this.title,
      required this.description,
      required this.eventVenue,
      required this.eventUrl,
      required this.eventTs,
      required this.createdBy,
      required this.createdOn,
      required this.updatedBy,
      required this.updatedOn,
      required this.lastDtToReg,
      required this.eventLikecount,
      required this.createdByName,
      required this.eventsMediaMaps,
      required this.eventviewd,
      required this.status,
      required this.eventEndTs});

  factory EventPostView.fromJson(Map<String, dynamic> json) => EventPostView(
      id: json["id"],
      periodId: json["periodId"],
      title: json["title"],
      description: json["description"],
      eventVenue: json["eventVenue"],
      eventUrl: json["eventUrl"],
      eventTs: json["eventTs"],
      eventEndTs: json["eventEndDate"]??'',
      createdBy: json["createdBy"],
      createdOn: json["createdOn"],
      updatedBy: json["updatedBy"],
      updatedOn: json["updatedOn"],
      lastDtToReg: json["lastDtToReg"],
      eventLikecount: json["eventLikecount"],
      createdByName: json["createdByName"],
      eventviewd: json["eventviewd"],
      eventsMediaMaps: List<EventsMediaMap>.from(
          json["eventsMediaMaps"].map((x) => EventsMediaMap.fromJson(x))),
      status: json['status'] ?? '');

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "eventVenue": eventVenue,
        "eventUrl": eventUrl,
        "eventTs": eventTs.toString(),
        "EventEndDate": eventEndTs.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "lastDtToReg": lastDtToReg.toString(),
        "eventLikecount": eventLikecount,
        "createdByName": createdByName,
        "eventsMediaMaps":
            List<dynamic>.from(eventsMediaMaps.map((x) => x.toJson())),
        "status": status
      };
}

class EventsMediaMap {
  int id;
  int eventsId;
  int mediaType;
  String mediaUrl;
  bool isActive;
  int? isSelected;

  EventsMediaMap(
      {required this.id,
      required this.eventsId,
      required this.mediaType,
      required this.mediaUrl,
      required this.isActive,
      this.isSelected});

  factory EventsMediaMap.fromJson(Map<String, dynamic> json) => EventsMediaMap(
      id: json["id"],
      eventsId: json["eventsId"],
      mediaType: json["mediaType"],
      mediaUrl: json["mediaUrl"],
      isActive: json["isActive"],
      isSelected: 0);

  Map<String, dynamic> toJson() => {
        "id": id,
        "eventsId": eventsId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
      };
}
