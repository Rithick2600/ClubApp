// To parse this JSON data, do
//     final recieptPost = recieptPostFromJson(jsonString);
// ignore_for_file: unnecessary_new

import 'dart:convert';
import 'package:clubapp/Service/ServicePutBody.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class RecieptPost {
  int? id;
  int? periodId;
  int? memberId;
  String? receiptNo;
  String? donationDt;
  int? fprojectId;
  double? amount;
  String? modeOfPayment;
  String? referenceNo;
  String? remarks;
  int? isNonMember;
  String? address;
  String? city;
  String? pincode;
  String? mobileNo;
  String? email;
  String? panNo;
  int? referanceMemberId;
  String? referanceProjectName;
  String? nonMemberName;
  String ?  referanceMemberName;
  int? stcode;
  String? msg;

  RecieptPost(
      {required this.id,
      required this.periodId,
      required this.memberId,
      required this.receiptNo,
      required this.donationDt,
      required this.fprojectId,
      required this.amount,
      required this.modeOfPayment,
      required this.referenceNo,
      required this.remarks,
      required this.address,
      required this.city,
      required this.email,
      required this.isNonMember,
      required this.mobileNo,
      required this.panNo,
      required this.pincode,
      required this.referanceMemberId,
      required this.referanceProjectName,
      required this.nonMemberName,
       this.referanceMemberName,
      this.msg,
      this.stcode});

  factory RecieptPost.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return RecieptPost(
          id: json["id"],
          periodId: json["periodId"],
          memberId: json["memberId"],
          receiptNo: json["receiptNo"],
          donationDt: json["donationDt"],
          fprojectId: json["fprojectId"],
          amount: json["amount"],
          modeOfPayment: json["modeOfPayment"],
          referenceNo: json["referenceNo"],
          remarks: json["remarks"],
          stcode: res.resCode,
          msg: null,
          address: json["address"],
          city: json["city"],
          email: json["email"],
          isNonMember: json["isNonMember"],
          mobileNo: json["mobileNo"],
          panNo: json["pan"],
          pincode: json["pincode"],
          referanceMemberId: json["referanceMemberId"],
          referanceProjectName: json["referanceProjectName"],
          nonMemberName:json['nonMemberName'],
          referanceMemberName:json['referanceMemberName']
          );
    } else {
      return RecieptPost(
          id: null,
          periodId: null,
          memberId: null,
          receiptNo: null,
          donationDt: null,
          fprojectId: null,
          amount: null,
          modeOfPayment: null,
          referenceNo: null,
          remarks: null,
          stcode: res.resCode,
          msg: res.responceBody,
          address: null,
          city: null,
          email: null,
          isNonMember: null,
          mobileNo: null,
          panNo: null,
          pincode: null,
          referanceMemberId: null,
          referanceProjectName: null,
          referanceMemberName:null,
          nonMemberName:null);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "memberId": memberId,
        "receiptNo": receiptNo,
        "donationDt": donationDt.toString(),
        "fprojectId": fprojectId,
        "amount": amount,
        "modeOfPayment": modeOfPayment,
        "referenceNo": referenceNo,
        "remarks": remarks,
        "isNonMember": isNonMember,
        "address": address,
        "city": city,
        "pincode": pincode,
        "mobileNo": mobileNo,
        "email": email,
        "panNo": panNo,
        "referanceMemberId": referanceMemberId,
        "referanceProjectName": referanceProjectName,
        "nonMemberName":nonMemberName,
      };

  static Future<RecieptPost> getValues(
      String meth, String token, RecieptPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePost.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return RecieptPost.fromJson(jsons, res);
  }

  static Future<RecieptPost> updateValues(
      String meth, String token, RecieptPost postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();

    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return RecieptPost.fromJson(jsons, res);
  }
}
