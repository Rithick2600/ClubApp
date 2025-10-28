// To parse this JSON data, do
//
//     final eventPost = eventPostFromJson(jsonString);

// ignore_for_file: unnecessary_new

import 'dart:convert';

import 'package:clubapp/Service/ServicePutBody.dart';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class EventPost {
  int? id;
  int? periodId;
  String? title;
  String? description;
  String? eventTs;
  String? eventEndTs;

  String? eventVenue;
  String? eventUrl;
  String? lastDtToReg;
  int? createdBy;
  String? createdOn;
  int? updatedBy;
  String? updatedOn;

  String? errorMsg;
  int? rescode;

  EventPost(
      {required this.id,
      required this.periodId,
      required this.title,
      required this.description,
      required this.eventTs,
      required this.eventEndTs,
      required this.eventVenue,
      required this.eventUrl,
      required this.lastDtToReg,
      required this.createdBy,
      required this.createdOn,
      required this.updatedBy,
      required this.updatedOn,
      this.errorMsg,
      this.rescode});

  static Future<EventPost> getValues(
      String meth, String token, EventPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return EventPost.fromJson(jsons, res);
  }

  factory EventPost.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return EventPost(
          id: json["id"],
          periodId: json["periodId"],
          title: json["title"],
          description: json["description"],
          eventTs: json["eventTs"],
          eventEndTs: json["EventEndDate"],
          eventVenue: json["eventVenue"],
          eventUrl: json["eventUrl"],
          lastDtToReg: json["lastDtToReg"],
          createdBy: json["createdBy"],
          createdOn: json["createdOn"],
          updatedBy: json["updatedBy"],
          updatedOn: json["updatedOn"],
          errorMsg: null,
          rescode: res.resCode);
    } else {
      return EventPost(
          id: null,
          periodId: null,
          title: null,
          description: null,
          eventTs: null,
          eventVenue: null,
          eventUrl: null,
          lastDtToReg: null,
          eventEndTs: null,
          createdBy: null,
          createdOn: null,
          updatedBy: null,
          updatedOn: null,
          errorMsg: res.responceBody,
          rescode: res.resCode);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "eventTs": eventTs.toString(),
        "EventEndDate": eventEndTs,
        "eventVenue": eventVenue,
        "eventUrl": eventUrl,
        "lastDtToReg": lastDtToReg.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
      };

  static Future<EventPost> updateValues(
      String meth, String token, EventPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return EventPost.fromJson(jsons, res);
  }
}

// mdeia

class EventsMediaDtos {
  int? eventsId;
  int? mediaType;
  String? mediaUrl;
  bool? isActive;
  String? formFiles;
  String? medianame;
  int? rescode;
  String? resmeg;

  EventsMediaDtos({
    required this.eventsId,
    required this.mediaType,
    required this.mediaUrl,
    required this.isActive,
    required this.rescode,
    required this.resmeg,
    this.formFiles,
    this.medianame,
  });

  static Future<EventsMediaDtos> getValues(
      String meth, String token, EventsMediaDtos postmembers) async {
    Responce res = new Responce();
    //  res = await GetJWTTokenS.callApi();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return EventsMediaDtos.fromJson(jsons, res);
  }

  factory EventsMediaDtos.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return EventsMediaDtos(
          eventsId: json["eventsId"],
          mediaType: json["mediaType"],
          mediaUrl: json["mediaUrl"],
          isActive: json["isActive"],
          rescode: res.resCode,
          resmeg: res.responceBody);
    } else {
      return EventsMediaDtos(
          eventsId: null,
          mediaType: null,
          mediaUrl: null,
          isActive: null,
          rescode: res.resCode,
          resmeg: res.responceBody);
    }
  }

  Map<String, dynamic> toJson() => {
        "eventsId": eventsId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
        // "formFiles": formFiles,
        // "mediaName": medianame,
      };
}
