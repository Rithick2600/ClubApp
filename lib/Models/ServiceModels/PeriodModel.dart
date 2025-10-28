// To parse this jsons data, do
//
//     final BookServ = BookServFromjsons(jsonsString);

import 'dart:convert';
import 'dart:developer';

import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/ServiceGet.dart';

import '../../Constant/Helper.dart';
import '../../Service/GetJWTToken.dart';
import 'ResPonceModel.dart';

class PeriodModelApi {
  List<PeriodModel>? book;
  String? errorMsg;
  int? stcode;
  PeriodModelApi(
      {required this.book, required this.errorMsg, required this.stcode});

  static Future<PeriodModelApi> getValues(String meth) async {
    Responce res = Responce();
    //  res = await GetJWTTokenS.callApi();

    res = await ServiceGet.callApi(meth, UserDetails.token);

    return PeriodModelApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory PeriodModelApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<PeriodModel> dataList =
          list.map((data) => PeriodModel.fromJson(data)).toList();

      return PeriodModelApi(book: dataList, stcode: code, errorMsg: null);
    } else {
      return PeriodModelApi(book: null, stcode: code, errorMsg: resp);
    }
  }
}

class PeriodModel {
  int id;
  String yr;
  DateTime fromDt;
  DateTime toDt;
  bool isActive;
  List<dynamic>? memberModelMaps;

  PeriodModel({
    required this.id,
    required this.yr,
    required this.fromDt,
    required this.toDt,
    required this.isActive,
    required this.memberModelMaps,
  });

  factory PeriodModel.fromJson(Map<String, dynamic> json) {
    print('PerioModel::' + json.toString());
    return PeriodModel(
      id: json['id'],
      yr: json['yr'],
      fromDt: DateTime.parse(json['fromDt']),
      toDt: DateTime.parse(json['toDt']),
      isActive: json['isActive'],
      memberModelMaps: json['memberPeriodMaps'],
    );
  }

  static Future<List<PeriodModel>> getValues(String meth) async {
    Responce res = Responce();
    String? token = await HelperFunctions.getJWTToken();
    log("token : $token ");

    res = await ServiceGet.callApi(meth, token!);
    List<PeriodModel> dataList = [];
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      var list = json.decode(res.responceBody!) as List;
      dataList = list.map((data) => PeriodModel.fromJson(data)).toList();
      return dataList;
    }

    return dataList;
    //PeriodModelApi.fromjsons(res.resCode!,res.responceBody!,);
  }
}
