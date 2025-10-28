// To parse this JSON data, do
//
//     final getDonarDetails = getDonarDetailsFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetDonarsApi {
  List<GetDonarDetails>? projectlist;
  String? errorMsg;
  int? stcode;
  GetDonarsApi(
      {required this.projectlist,
      required this.errorMsg,
      required this.stcode});

  static Future<GetDonarsApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return GetDonarsApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory GetDonarsApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<GetDonarDetails> dataList =
          list.map((data) => GetDonarDetails.fromJson(data)).toList();

      return GetDonarsApi(projectlist: dataList, stcode: code, errorMsg: null);
    } else {
      return GetDonarsApi(projectlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class GetDonarDetails {
  String donarName;
  double donatedAmount;

  GetDonarDetails({
    required this.donarName,
    required this.donatedAmount,
  });

  factory GetDonarDetails.fromJson(Map<String, dynamic> json) =>
      GetDonarDetails(
        donarName: json["donarName"],
        donatedAmount: json["totalAmount"],
      );

  Map<String, dynamic> toJson() => {
        "donarName": donarName,
        "donatedAmount": donatedAmount,
      };
}
