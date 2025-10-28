// To parse this JSON data, do
//
//     final voucherPostModel = voucherPostModelFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Service/ServicePutBody.dart';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class VoucherPostModel {
    int ?id;
    int ?periodId;
    int ?bankId;
    String? docNo;
    String ?docDate;
    double ?amount;
    String? paidTo;
    String ?refNo;
    String ?refDate;
    String ?remarks;
    String ?forProject;
    String ?modeofPayment;
    int ?createdBy;
    String? createdOn;
    int ?updatedBy;
    String ?updatedOn;
    String? invoice;
    int ?status;

    String? errorMsg;
    int? rescode;

    static Future<VoucherPostModel> getValues(String meth,String token,VoucherPostModel postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return VoucherPostModel.fromJson(jsons,res);
  }

    VoucherPostModel({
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
        required this.invoice,
        this.errorMsg,
        this.rescode
    });

    factory VoucherPostModel.fromJson(Map<String, dynamic> json,Responce res ) {
      if(res.resCode!>= 200 && res.resCode!<= 210){
        return VoucherPostModel(
        id: json["id"],
        periodId: json["periodId"],
        bankId: json["bankId"],
        docNo: json["docNo"],
        docDate: json["docDate"],
        amount: json["amount"],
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
        invoice: json['invoiceName'],
        rescode: res.resCode,
        errorMsg:null
    );

      }else{
return VoucherPostModel(
        id: null,
        periodId: null,
        bankId: null,
        docNo: null,
        docDate: null,
        amount: null,
        paidTo: null,
        refNo: null,
        refDate: null,
        remarks: null,
        forProject: null,
        modeofPayment: null,
        createdBy: null,
        createdOn: null,
        updatedBy: null,
        updatedOn: null,
        status: null,
        rescode: res.resCode,
        errorMsg: res.responceBody, invoice: null
    );

      }
    } 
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
        "invoiceName":invoice,
        "status": status,
    };

        static Future<VoucherPostModel> putValues(String meth,String token,VoucherPostModel postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return VoucherPostModel.fromJson(jsons,res);
  }

}
