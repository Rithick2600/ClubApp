// To parse this JSON data, do
//
//     final MeetingPostModel = MeetingPostModelFromJson(jsonString);

// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Service/ServicePutBody.dart';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class MeetingPostModel {
  int? id;
  int? periodId;
  int? meetingtype;
  String? title;
  String? description;
  String? meetingTs;
  String? meetingVenue;
  String? lastDtToReg;
  int? createdBy;
  String? createdOn;
  int? updatedBy;
  String? updatedOn;
  String? errorMsg;
  int? rescode;
  String? meetingUrl;
  String? attendance;
  String? fromTime;
  String? toTime;
  MeetingPostModel(
      {required this.id,
      required this.periodId,
      required this.title,
      required this.description,
      required this.meetingTs,
      required this.meetingVenue,
      required this.meetingUrl,
      required this.lastDtToReg,
      required this.createdBy,
      required this.createdOn,
      required this.updatedBy,
      required this.updatedOn,
      required this.meetingtype,
      required this.attendance,
      this.errorMsg,
      this.rescode,
      required this.fromTime,
      required this.toTime});

  static Future<MeetingPostModel> getValues(
      String meth, String token, MeetingPostModel postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return MeetingPostModel.fromJson(jsons, res);
  }

  factory MeetingPostModel.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return MeetingPostModel(
          id: json["id"],
          periodId: json["periodId"],
          meetingtype: json["meetingType"],
          title: json["title"],
          description: json["description"],
          meetingTs: json["meetingTs"],
          meetingVenue: json["venue"],
          meetingUrl: json["meetingUrl"],
          lastDtToReg: json["lastDtToReg"],
          createdBy: json["createdBy"],
          createdOn: json["createdOn"],
          updatedBy: json["updatedBy"],
          updatedOn: json["updatedOn"],
          attendance: json['MeetingMemberPreferance'],
          errorMsg: null,
          rescode: res.resCode,
          fromTime: json['fromTime'],
          toTime: json['toTime']);
    } else {
      return MeetingPostModel(
          id: null,
          periodId: null,
          title: null,
          description: null,
          meetingTs: null,
          meetingVenue: null,
          meetingUrl: null,
          lastDtToReg: null,
          createdBy: null,
          createdOn: null,
          updatedBy: null,
          updatedOn: null,
          meetingtype: null,
          attendance: null,
          errorMsg: res.responceBody,
          rescode: res.resCode,
          toTime: null,
          fromTime: null);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "meetingTs": meetingTs.toString(),
        "fromTime": fromTime,
        "toTime": toTime,
        "venue": meetingVenue,
        "meetingUrl": meetingUrl,
        "theme": "string",
        "meetingType": meetingtype,
        "lastDtToReg": lastDtToReg.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "MeetingMemberPreferance": attendance,
      };

  static Future<MeetingPostModel> updateValues(
      String meth, String token, MeetingPostModel postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return MeetingPostModel.fromJson(jsons, res);
  }
}

// mdeia

class MeetingMediaDtos {
  int? id;
  int? meetingId;
  int? mediaType;
  String? mediaUrl;
  bool? isActive;
  String? formFiles;
  String? medianame;
  int? rescode;
  String? resmeg;

  MeetingMediaDtos({
    required this.id,
    required this.meetingId,
    required this.mediaType,
    required this.mediaUrl,
    required this.isActive,
    required this.rescode,
    required this.resmeg,
    this.formFiles,
    this.medianame,
  });

  static Future<MeetingMediaDtos> getValues(
      String meth, String token, MeetingMediaDtos postmembers) async {
    Responce res = new Responce();
    //  res = await GetJWTTokenS.callApi();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return MeetingMediaDtos.fromJson(jsons, res);
  }

  factory MeetingMediaDtos.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return MeetingMediaDtos(
          id: json["id"],
          meetingId: json["meetingId"],
          mediaType: json["mediaType"],
          mediaUrl: json["mediaUrl"],
          isActive: json["isActive"],
          rescode: res.resCode,
          resmeg: res.responceBody);
    } else {
      return MeetingMediaDtos(
          id: null,
          meetingId: null,
          mediaType: null,
          mediaUrl: null,
          isActive: null,
          rescode: res.resCode,
          resmeg: res.responceBody);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": 0,
        "meetingId": meetingId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
        // "formFiles": formFiles,
        // "mediaName": medianame,
      };
}
