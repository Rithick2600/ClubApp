// To parse this JSON data, do
//
//     final loginSubs = loginSubsFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:clubapp/Service/ServicePost.dart';

class LoginSubsGetApi {
  List<LoginSubs>? Projectlist;
  String? errorMsg;
  int? stcode;
  LoginSubsGetApi(
      {required this.Projectlist,
      required this.errorMsg,
      required this.stcode});

  static Future<LoginSubsGetApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return LoginSubsGetApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

   static Future<Responce> postAmt(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServicePostNoBody.callApi(meth, UserDetails.token);
    return res;
  }

  factory LoginSubsGetApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<LoginSubs> dataList =
          list.map((data) => LoginSubs.fromJson(data)).toList();

      return LoginSubsGetApi(
          Projectlist: dataList, stcode: code, errorMsg: null);
    } else {
      return LoginSubsGetApi(Projectlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class LoginSubs {
  int id;
  String yr;
  DateTime fromDt;
  DateTime toDt;
  bool isActive;
  double amount;
  List<dynamic> memberPeriodMaps;

  LoginSubs({
    required this.id,
    required this.yr,
    required this.fromDt,
    required this.toDt,
    required this.isActive,
    required this.amount,
    required this.memberPeriodMaps,
  });

  factory LoginSubs.fromJson(Map<String, dynamic> json) => LoginSubs(
        id: json["id"],
        yr: json["yr"],
        fromDt: DateTime.parse(json["fromDt"]),
        toDt: DateTime.parse(json["toDt"]),
        isActive: json["isActive"],
        amount: json["amount"],
        memberPeriodMaps:
            List<dynamic>.from(json["memberPeriodMaps"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "yr": yr,
        "fromDt": fromDt.toIso8601String(),
        "toDt": toDt.toIso8601String(),
        "isActive": isActive,
        "amount": amount,
        "memberPeriodMaps": List<dynamic>.from(memberPeriodMaps.map((x) => x)),
      };
}
