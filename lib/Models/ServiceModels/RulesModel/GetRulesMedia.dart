// To parse this JSON data, do
//
//     final RulesMediaByPidm = RulesMediaByPidmFromJson(jsonString);
import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class CallRulesMediaApi {
  List<RulesMediaByPidm>? bookMedia;
  String? errorMsg;
  int? stcode;
  CallRulesMediaApi(
      {required this.bookMedia, required this.errorMsg, required this.stcode});

  static Future<CallRulesMediaApi> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return CallRulesMediaApi.fromjsons(res);
  }

  factory CallRulesMediaApi.fromjsons(Responce resp) {
    if (resp.resCode! >= 200 && resp.resCode! <= 210) {
      var list = json.decode(resp.responceBody!) as List;
      List<RulesMediaByPidm> dataList =
          list.map((data) => RulesMediaByPidm.fromJson(data)).toList();
      if (dataList.isEmpty) {
        return CallRulesMediaApi(
            bookMedia: null, stcode: resp.resCode, errorMsg: resp.responceBody);
      } else {
        return CallRulesMediaApi(
            bookMedia: dataList, stcode: resp.resCode, errorMsg: null);
      }
    } else {
      return CallRulesMediaApi(
          bookMedia: null, stcode: resp.resCode, errorMsg: resp.responceBody);
    }
  }
}

class RulesMediaByPidm extends MediaFiles {
  int id;
  int booksId;
  bool isActive;

  RulesMediaByPidm({
    required this.id,
    required this.booksId,
    required super.mediaType,
    required super.mediaUrl,
    required this.isActive,
  });

  factory RulesMediaByPidm.fromJson(Map<String, dynamic> json) =>
      RulesMediaByPidm(
        id: json["id"],
        booksId: json["rulesId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "rulesId": booksId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
      };
}
