// To parse this JSON data, do
//
//     final subscriptionGet = subscriptionGetFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class SubscriptionGetApi{

List<SubscriptionGet> ?Projectlist;
    String? errorMsg;
    int? stcode;
SubscriptionGetApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<SubscriptionGetApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return SubscriptionGetApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory SubscriptionGetApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<SubscriptionGet> dataList =
          list.map((data) => SubscriptionGet.fromJson(data)).toList();

   return  SubscriptionGetApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
      }
      else{
      return  SubscriptionGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}

class SubscriptionGet {
    int id;
    int periodId;
    String name;
    int isFixedAmount;
    double amount;
    int bankId;
    String subscriptionFrom;
    String subscriptionTo;
    int intervalType;
    int interval;
    List<dynamic> subscriptionTrans;

    SubscriptionGet({
        required this.id,
        required this.periodId,
        required this.name,
        required this.isFixedAmount,
        required this.amount,
        required this.bankId,
        required this.subscriptionFrom,
        required this.subscriptionTo,
        required this.intervalType,
        required this.interval,
        required this.subscriptionTrans,
    });

    factory SubscriptionGet.fromJson(Map<String, dynamic> json) => SubscriptionGet(
        id: json["id"],
        periodId: json["periodId"],
        name: json["name"],
        isFixedAmount: json["isFixedAmount"],
        amount: json["amount"],
       bankId: json["bankId"]??0,
        subscriptionFrom: json["subscriptionFrom"]??'',
        subscriptionTo: json["subscriptionTo"]??'',
        intervalType: json["intervalType"]??0,
        interval: json["interval"]??0,
        subscriptionTrans: List<dynamic>.from(json["subscriptionTrans"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "name": name,
        "isFixedAmount": isFixedAmount,
        "amount": amount,
        "bankId": bankId,
        "subscriptionFrom": subscriptionFrom.toString(),
        "subscriptionTo": subscriptionTo.toString(),
        "intervalType": intervalType,
        "interval": interval,
        "subscriptionTrans": List<dynamic>.from(subscriptionTrans.map((x) => x)),
    };
}
