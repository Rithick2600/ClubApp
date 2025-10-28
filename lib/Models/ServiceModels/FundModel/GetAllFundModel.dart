// To parse this JSON data, do
//
//     final fundPGetAllAmt = fundPGetAllAmtFromJson(jsonString);


import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class FundAmountApi{

List<FundPGetAllAmt> ?projectlist;
    String? errorMsg;
    int? stcode;
FundAmountApi({
  required this.projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<FundAmountApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return FundAmountApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory FundAmountApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<FundPGetAllAmt> dataList =
          list.map((data) => FundPGetAllAmt.fromJson(data)).toList();

   return  FundAmountApi(
        projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
      }
      else{
      return  FundAmountApi(
        projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}
class FundPGetAllAmt {
    int id;
    int periodId;
    int memberId;
    DateTime donationDt;
    int fprojectId;
    double amount;
    String referenceNo;
    String remarks;

    FundPGetAllAmt({
        required this.id,
        required this.periodId,
        required this.memberId,
        required this.donationDt,
        required this.fprojectId,
        required this.amount,
        required this.referenceNo,
        required this.remarks,
    });

    factory FundPGetAllAmt.fromJson(Map<String, dynamic> json) => FundPGetAllAmt(
        id: json["id"],
        periodId: json["periodId"],
        memberId: json["memberId"],
        donationDt: DateTime.parse(json["donationDt"]),
        fprojectId: json["fprojectId"],
        amount: double.parse(json["amount"].toString()),
        referenceNo: json["referenceNo"]??'',
        remarks: json["remarks"]??'',
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "memberId": memberId,
        "donationDt": donationDt.toIso8601String(),
        "fprojectId": fprojectId,
        "amount": amount,
        "referenceNo": referenceNo,
        "remarks": remarks,
    };
}
