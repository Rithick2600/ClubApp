// To parse this JSON data, do
//
//     final FundRaisPost = FundRaisPostFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Service/ServicePutBody.dart';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

// webSiteId
class FundRaisPost {
  int? id;
  int? periodId;
  String? title;
  String? description;
  String? projectDt;
  int? createdBy;
  String? createdOn;
  int? updatedBy;
  String? updatedOn;
  double? projectValue;
  String? errorMsg;
  String? websiteID;
  int? rescode;
  FundRaisPost(
      {required this.id,
      required this.periodId,
      required this.title,
      required this.description,
      required this.projectDt,
      required this.createdBy,
      required this.createdOn,
      required this.updatedBy,
      required this.updatedOn,
      required this.projectValue,
      required this.websiteID,
      this.errorMsg,
      this.rescode});

  static Future<FundRaisPost> getValues(
      String meth, String token, FundRaisPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return FundRaisPost.fromJson(jsons, res);
  }

  factory FundRaisPost.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return FundRaisPost(
          id: json["id"],
          periodId: json["periodId"],
          title: json["title"],
          description: json["description"],
          projectDt: json["projectDt"],
          createdBy: json["createdBy"],
          createdOn: json["createdOn"],
          updatedBy: json["updatedBy"],
          updatedOn: json["updatedOn"],
          projectValue: json["projectValue"],
          websiteID: json["webSiteId"],
          errorMsg: null,
          rescode: res.resCode);
    } else {
      return FundRaisPost(
          id: null,
          periodId: null,
          title: null,
          description: null,
          projectDt: null,
          createdBy: null,
          createdOn: null,
          updatedBy: null,
          updatedOn: null,
          projectValue: null,
          websiteID: null,
          errorMsg: res.responceBody,
          rescode: res.resCode);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "projectValue": projectValue,
        "projectDt": projectDt.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "webSiteId": websiteID.toString()
      };

  static Future<FundRaisPost> updateValues(
      String meth, String token, FundRaisPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return FundRaisPost.fromJson(jsons, res);
  }
}

class FundMediaDtos {
  int? id;
  int? projectId;
  int? mediaType;
  String? mediaUrl;
  bool? isActive;
  String? formFiles;
  String? medianame;
  int? rescode;
  String? resmeg;

  FundMediaDtos({
    required this.id,
    required this.projectId,
    required this.mediaType,
    required this.mediaUrl,
    required this.isActive,
    required this.rescode,
    required this.resmeg,
    this.formFiles,
    this.medianame,
  });

  static Future<FundMediaDtos> getValues(
      String meth, String token, FundMediaDtos postmembers) async {
    Responce res = new Responce();
    //  res = await GetJWTTokenS.callApi();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return FundMediaDtos.fromJson(jsons, res);
  }

  factory FundMediaDtos.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return FundMediaDtos(
          id: json['id'],
          projectId: json["projectId"],
          mediaType: json["mediaType"],
          mediaUrl: json["mediaUrl"],
          isActive: json["isActive"],
          rescode: res.resCode,
          resmeg: res.responceBody);
    } else {
      return FundMediaDtos(
          id: null,
          projectId: null,
          mediaType: null,
          mediaUrl: null,
          isActive: null,
          rescode: res.resCode,
          resmeg: res.responceBody);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
        // "formFiles": formFiles,
        // "projectMediaName": medianame,
      };
}
