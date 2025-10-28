// To parse this JSON data, do
//
//     final recieptGetAll = recieptGetAllFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetALLReceiptApi {
  List<RecieptGetAll>? getAllReceipt;
  String? errorMsg;
  int? stcode;
  GetALLReceiptApi(
      {required this.getAllReceipt,
      required this.errorMsg,
      required this.stcode});

  static Future<GetALLReceiptApi> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetALLReceiptApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory GetALLReceiptApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      if (list.isNotEmpty) {
        List<RecieptGetAll> dataList =
            list.map((data) => RecieptGetAll.fromJson(data)).toList();

        return GetALLReceiptApi(
            getAllReceipt: dataList, stcode: code, errorMsg: null);
      } else {
        return GetALLReceiptApi(
            getAllReceipt: null, stcode: code, errorMsg: resp);
      }
    } else {
      return GetALLReceiptApi(
          getAllReceipt: null, stcode: code, errorMsg: resp);
    }
  }
}

class RecieptGetAll {
  int receipt;
  String receiptNo;
  String donationDt;
  String modeOfPayment;
  double amount;
  int fprojectId;
  int memberId;
  String referenceNo;
  String remarks;
  String name;
  String address;
  String email;
  String mobileNo;
  String area;
  String NonMemberName;
  String pan;
  String title;
  String pinCode;
  int isNonMember;
  String nonmemberAddres;
  String nonMemeberPincode;
  String city;
  String nonMemeberMobile;
  String nonMemeberEmail;
  String nonmememberPan;
  int referanceMemberId;
  String referanceProjectName;
  String ?  referanceMemberName;
  String? month;

  RecieptGetAll({
    required this.receipt,
    required this.receiptNo,
    required this.donationDt,
    required this.modeOfPayment,
    required this.amount,
    required this.fprojectId,
    required this.memberId,
    required this.referenceNo,
    required this.remarks,
    required this.name,
    required this.address,
    required this.email,
    required this.mobileNo,
    required this.area,
    required this.NonMemberName,
    required this.pan,
    required this.city,
    required this.isNonMember,
    required this.nonMemeberEmail,
    required this.nonMemeberMobile,
    required this.nonMemeberPincode,
    required this.nonmemberAddres,
    required this.nonmememberPan,
    required this.pinCode,
    required this.referanceMemberId,
    required this.referanceProjectName,
    required this.title,
    required this.referanceMemberName,
    required this.month
  });

  factory RecieptGetAll.fromJson(Map<String, dynamic> json) => RecieptGetAll(
      receipt: json["receipt"],
      receiptNo: json["receiptNo"].toString(),
      donationDt: json["donationDt"],
      modeOfPayment: json["modeOfPayment"] ?? '',
      amount: double.parse(json["amount"].toString()),
      fprojectId: json["fprojectId"]??0,
      memberId: json["memberId"],
      referenceNo: json["referenceNo"] ?? "",
      remarks: json["remarks"] ?? '',
      name: json["name"] ?? '',
      address: json["address"] ?? '',
      email: json["email"] ?? "",
      mobileNo: json["mobileNo"] ?? "",
      area: json["area"] ?? '',
      NonMemberName: json['nonMemberName'] ?? '',
      pan: json['pan']??'',
      referanceProjectName: json['referanceProjectName']??'',
      nonMemeberPincode: json['nonMemeberPincode']??'',
      isNonMember: json['isNonMember']??0,
      city: json['city']??'',
      nonMemeberEmail: json['nonMemeberEmail']??'',
      nonmemberAddres: json['nonmemberAddres']??'',
      nonMemeberMobile: json['nonMemeberMobile']??'',
      nonmememberPan: json['nonmememberPan']??'',
      pinCode: json['pinCode']??'',
      referanceMemberId: json['referanceMemberId']??0,
      title: json['title']??'',
      referanceMemberName: json['referanceMemberName']??"",
      month: Config.getMonthName(json["donationDt"])
      );

  Map<String, dynamic> toJson() => {
        "receipt": receipt,
        "receiptNo": receiptNo,
        "donationDt": donationDt.toString(),
        "modeOfPayment": modeOfPayment,
        "amount": amount,
        "fprojectId": fprojectId,
        "memberId": memberId,
        "referenceNo": referenceNo,
        "remarks": remarks,
        "name": name,
        "address": address,
        "email": email,
        "mobileNo": mobileNo,
        "area": area,
        "NonMemberName": NonMemberName
      };
}
