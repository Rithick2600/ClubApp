// To parse this JSON data, do
//
//     final voucherGet = voucherGetFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../Service/GetJWTToken.dart';
import '../../Service/ServiceGet.dart';
import 'ResPonceModel.dart';

class GetVoucherMod{

List<VoucherGet> ?allMembers;
    String? errorMsg;
    int? stcode;
GetVoucherMod({
  required this.allMembers,
  required this.errorMsg,
  required this.stcode
});

       static Future<GetVoucherMod> getValues(String meth)async{
    Responce res = Responce();
  //  res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
    return GetVoucherMod.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetVoucherMod.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
    if(list.isNotEmpty){
   List<VoucherGet> dataList =
          list.map((data) => VoucherGet.fromJson(data)).toList();

   return  GetVoucherMod(
        allMembers:dataList,
        stcode: code,
        errorMsg: null
    );
    }else{
        return  GetVoucherMod(
        allMembers:null,
        stcode: code,
        errorMsg: resp
    );
    }
   
      }
      else{
      return  GetVoucherMod(
        allMembers:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}


class VoucherGet {
    int id;
    int periodId;
    int bankId;
    String docNo;
    String docDate;
    double amount;
    String paidTo;
    String refNo;
    String refDate;
    String remarks;
    String forProject;
    String modeofPayment;
    int createdBy;
    String createdOn;
    int updatedBy;
    String updatedOn;
    int status;
    String invoiceName;
    List<VoucherMediaMap> voucherMediaMaps;
    String month;
    VoucherGet({
        required this.id,
        required this.periodId,
        required this.bankId,
        required this.docNo,
        required this.docDate,
        required this.amount,
        required this.paidTo,
        required this.refNo,
        required this.refDate,
        required this.remarks,
        required this.forProject,
        required this.modeofPayment,
        required this.createdBy,
        required this.createdOn,
        required this.updatedBy,
        required this.updatedOn,
        required this.status,
        required this.voucherMediaMaps,
        required this.invoiceName,
        required this.month
    });

    factory VoucherGet.fromJson(Map<String, dynamic> json) => VoucherGet(
        id: json["id"],
        periodId: json["periodId"],
        bankId: json["bankId"],
        docNo: json["docNo"],
        docDate: json["docDate"],
        amount: double.parse(json["amount"].toString()),
        paidTo: json["paidTo"],
        refNo: json["refNo"],
        refDate: json["refDate"],
        remarks: json["remarks"],
        forProject: json["forProject"],
        modeofPayment: json["modeofPayment"],
        createdBy: json["createdBy"],
        createdOn: json["createdOn"],
        updatedBy: json["updatedBy"],
        updatedOn: json["updatedOn"],
        status: json["status"],
        invoiceName:json["invoiceName"]??'',
        month: Config.getMonthName(json["docDate"]),
        voucherMediaMaps: List<VoucherMediaMap>.from(json["voucherMediaMaps"].map((x) => VoucherMediaMap.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "bankId": bankId,
        "docNo": docNo,
        "docDate": docDate.toString(),
        "amount": amount,
        "paidTo": paidTo,
        "refNo": refNo,
        "refDate": refDate.toString(),
        "remarks": remarks,
        "forProject": forProject,
        "modeofPayment": modeofPayment,
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "status": status,
    };
}

class VoucherMediaMap {
    int id;
    int voucherId;
    int mediaType;
    String mediaUrl;
    bool isActive;

    VoucherMediaMap({
        required this.id,
        required this.voucherId,
        required this.mediaType,
        required this.mediaUrl,
        required this.isActive,
    });

    factory VoucherMediaMap.fromJson(Map<String, dynamic> json) => VoucherMediaMap(
        id: json["id"],
        voucherId: json["voucherId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "voucherId": voucherId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
    };
}
