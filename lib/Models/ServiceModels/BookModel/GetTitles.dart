import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'package:clubapp/Service/ServiceGet.dart';

class GetTitles {
  List<String>? titles;
  String? errorMsg;
  int? stcode;
  GetTitles(
      {required this.titles, required this.errorMsg, required this.stcode});

  static Future<GetTitles> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetTitles.fromjsons(res);
  }

  factory GetTitles.fromjsons(Responce resp) {
    if (resp.resCode! >= 200 && resp.resCode! <= 210) {
      var list = json.decode(resp.responceBody!) as List;
      if (list.isNotEmpty) {
     List<String> dataa =     list.map((e) => e.toString()).toList();
        return GetTitles(
            titles: dataa, stcode: resp.resCode, errorMsg: null);
      } else {
        return GetTitles(
            titles: null, stcode: resp.resCode, errorMsg: resp.responceBody);
      }
    } else {
      return GetTitles(
          titles: null, stcode: resp.resCode, errorMsg: resp.responceBody);
    }
  }
}
