// To parse this JSON data, do
//
//     final fundByPidm = fundByPidmFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class FundApi {
  List<FundByPidm>? Projectlist;
  String? errorMsg;
  int? stcode;
  FundApi(
      {required this.Projectlist,
      required this.errorMsg,
      required this.stcode});

  static Future<FundApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return FundApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory FundApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<FundByPidm> dataList =
          list.map((data) => FundByPidm.fromJson(data)).toList();
      if (dataList.isEmpty) {
        return FundApi(
            Projectlist: null,
            stcode: code,
            errorMsg: "No Fund Project to show..!!");
      } else {
        return FundApi(Projectlist: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return FundApi(Projectlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class FundByPidm {
  int id;
  int periodId;
  String title;
  String description;
  String projectDt;
  int createdBy;
  String createdOn;
  int updatedBy;
  String updatedOn;
  double projectValue;
  double paidAmt;
  int percent;
  int commentsCnt;
  int viewCnt;
  String createdByName;
  int viewedByMember;
  String media_Url;
  int isActive;
  String websiteID;

  FundByPidm(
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
      required this.commentsCnt,
      required this.viewCnt,
      required this.createdByName,
      required this.paidAmt,
      required this.percent,
      required this.viewedByMember,
      required this.media_Url,
      required this.isActive,
      required this.websiteID});

  factory FundByPidm.fromJson(Map<String, dynamic> json) => FundByPidm(
        id: json["id"],
        periodId: json["period_Id"],
        title: json["title"],
        description: json["description"] ?? '',
        projectDt: json["projectDt"],
        createdBy: json["createdBy"],
        createdOn: json["createdOn"],
        updatedBy: json["updatedBy"],
        updatedOn: json["updatedOn"],
        projectValue: json["projectValue"]?.toDouble(),
        commentsCnt: json["commentsCnt"] ?? 0,
        viewCnt: json["viewCnt"] ?? 0,
        createdByName: json["createdByName"],
        viewedByMember: json["viewedByMember"],
        paidAmt: 0,
        percent: 0,
        media_Url: json["media_Url"].toString(),
        isActive: json["isActive"],
        websiteID: json["webSiteId"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "period_Id": periodId,
        "title": title,
        "description": description,
        "projectDt": projectDt.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "projectValue": projectValue,
        "commentsCnt": commentsCnt,
        "viewCnt": viewCnt,
        "createdByName": createdByName,
        "media_Url": media_Url
      };
}
