// To parse this JSON data, do
//
//     final postPanDetails = postPanDetailsFromJson(jsonString);

import 'dart:convert';
import 'dart:developer';

import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';

class PostPanDetails {
  int? id;
  String? pan;
  String? aadar;
  int? isPanorAdhaar;
  int? stcode;
  String? status;

  PostPanDetails(
      {required this.id,
      required this.pan,
      required this.aadar,
      required this.isPanorAdhaar,
      this.status,
      this.stcode});

  factory PostPanDetails.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return PostPanDetails(
          id: json['id'],
          pan: json['pan'],
          aadar: json['aadar'],
          isPanorAdhaar:json['isPanorAdhaar'],
          status: null,
          stcode: res.resCode);
    } else {
      return PostPanDetails(
          id: null,
          pan: null,
          aadar: null,
          isPanorAdhaar:null,
          status: res.responceBody,
          stcode: res.resCode);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "pan": pan,
        "aadharNo": aadar,
        "isPanorAdhaar":isPanorAdhaar
      };

  static Future<PostPanDetails> putValues(
      String meth, String token, PostPanDetails datapan) async {
    Responce res = new Responce();
    var body = datapan.toJson();
    log("body: " + body.toString());
    res = await ServicePutBody.callApi(meth, token, body);
    Map<String, dynamic> jsons = {};
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      jsons = jsonDecode(res.responceBody!);
    }
    return PostPanDetails.fromJson(jsons, res);
  }
}
