// To parse this JSON data, do
//     final NewMemRecieptPost = NewMemRecieptPostFromJson(jsonString);
// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:clubapp/Service/ServicePutBody.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class GetALLNewMemberReceiptApi {
  List<NewMemRecieptPost>? getAllReceipt;
  String? errorMsg;
  int? stcode;
  GetALLNewMemberReceiptApi(
      {required this.getAllReceipt,
      required this.errorMsg,
      required this.stcode});

  static Future<GetALLNewMemberReceiptApi> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetALLNewMemberReceiptApi.fromjsons(res);
  }

  factory GetALLNewMemberReceiptApi.fromjsons( Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      var list = json.decode(res.responceBody!) as List;
      if (list.isNotEmpty) {
        List<NewMemRecieptPost> dataList =
            list.map((data) => NewMemRecieptPost.fromJson(
              data,res)).toList();

        return GetALLNewMemberReceiptApi(
            getAllReceipt: dataList, stcode: res.resCode, errorMsg: null);
      } else {
        return GetALLNewMemberReceiptApi(
            getAllReceipt: null, stcode: res.resCode, errorMsg: res.responceBody);
      }
    } else {
      return GetALLNewMemberReceiptApi(
          getAllReceipt: null, stcode: res.resCode, errorMsg: res.responceBody);
    }
  }
}

class NewMemRecieptPost {

    int? periodId;
    String? mobileNo;
    String? receiptNo;
    String? donationDt;
    double? amount;
    String? modeOfPayment;
    String? referanceProjectName;
    //
    int? receipt;
    String? title;
    String ? name;
    String? month;
  int? stcode;
  String? msg;

  NewMemRecieptPost(
      { required this.periodId,
        required this.mobileNo,
        required this.receiptNo,
        required this.donationDt,
        required this.amount,
        required this.modeOfPayment,
       required this.referanceProjectName,
        this.receipt,
        this.name,
        this.title,
         this.month,
      this.msg,
      this.stcode});

  factory NewMemRecieptPost.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return NewMemRecieptPost(
          periodId: json["periodId"],
          receiptNo: json["receiptNo"]??'',
          donationDt: json["donationDt"]??'',
          amount: json["amount"],
          modeOfPayment: json["modeOfPayment"]??'',
          stcode: res.resCode,
          msg: null,
          mobileNo: json["mobileNo"]??'',
          referanceProjectName:json['referanceProjectName']??'',
          receipt: json['receipt']??0,
          name: json['name']??'',
          month: Config.getMonthName(json["donationDt"])
          );
    } else {
      return NewMemRecieptPost(
          periodId: null,
          receiptNo: null,
          donationDt: null,
          amount: null,
          modeOfPayment: null,
          stcode: res.resCode,
          msg: res.responceBody,
          mobileNo: null,
          referanceProjectName: null,
          receipt: null,
          name: null
          );
    }
  }

  Map<String, dynamic> toJson() => {
        "periodId": periodId,
        "receiptNo": receiptNo,
        "donationDt": donationDt.toString(),
        "amount": amount,
        "modeOfPayment": modeOfPayment,
        "mobileNo": mobileNo,
        "referanceProjectName":referanceProjectName
      };

  static Future<NewMemRecieptPost> postdata(
      String meth, String token, NewMemRecieptPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return NewMemRecieptPost.fromJson(jsons, res);
  }

  static Future<NewMemRecieptPost> updateValues(
      String meth, String token, NewMemRecieptPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return NewMemRecieptPost.fromJson(jsons, res);
  }

}
