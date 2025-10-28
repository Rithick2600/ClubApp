// To parse this JSON data, do
//
//     final GetDonarData = GetDonarDataFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';

class GetDonarDataApi {
  List<GetDonarData>? projectcmtlist;
  String? errorMsg;
  int? stcode;
  GetDonarDataApi(
      {required this.projectcmtlist,
      required this.errorMsg,
      required this.stcode});

  static Future<GetDonarDataApi> getValues(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetDonarDataApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory GetDonarDataApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<GetDonarData> dataList =
          list.map((data) => GetDonarData.fromJson(data)).toList();

      if (dataList.isEmpty) {
        return GetDonarDataApi(
            projectcmtlist: null, stcode: code, errorMsg: 'No data found..!!');
      } else {
        return GetDonarDataApi(
            projectcmtlist: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return GetDonarDataApi(
          projectcmtlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class GetDonarData {
  String? donarName;
  double? totalAmount;

  GetDonarData({
    required this.donarName,
    required this.totalAmount,
  });

  factory GetDonarData.fromJson(Map<String, dynamic> json) {
    //, Responce res
    return GetDonarData(
      donarName: json["donarName"],
      totalAmount: json["totalAmount"],
    );
  }
}
