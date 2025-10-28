// To parse this JSON data, do
//
//     final getDashboardCount = getDashboardCountFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetDashboardCount {
    int? unlikedprojectcount;
    int? unliedFprojectcount;
    int ?unlikedbookscount;
    int ?unlikedeventscount;
    int ?unlikedmeetingcount;
    int ? unlikedrulescount;
    int? stcode;
    String? msg;

    GetDashboardCount({
        required this.unlikedprojectcount,
        required this.unliedFprojectcount,
        required this.unlikedbookscount,
        required this.unlikedeventscount,
        required this.unlikedmeetingcount,
        required this.unlikedrulescount,
         this.msg,
         this.stcode
    });

    factory GetDashboardCount.fromJson(Map<String, dynamic> json, Responce res) {
      if(res.resCode! >= 200 && res.resCode! <= 210){
        return GetDashboardCount(
        unlikedprojectcount: json["unlikedprojectcount"],
        unliedFprojectcount: json["unliedFprojectcount"],
        unlikedbookscount: json["unlikedbookscount"],
        unlikedeventscount: json["unlikedeventscount"],
        unlikedmeetingcount: json["unlikedmeetingcount"],
        unlikedrulescount: json["unlikedrulescount"],
        stcode: res.resCode,
        msg: null
    );

      }

      else {
        return GetDashboardCount(
        unlikedprojectcount: null,
        unliedFprojectcount: null,
        unlikedbookscount: null,
        unlikedeventscount: null,
        unlikedmeetingcount:null,
        unlikedrulescount:null,
        stcode: res.resCode,
        msg: res.responceBody
    );
      }
    }

    Map<String, dynamic> toJson() => {
        "unlikedprojectcount": unlikedprojectcount,
        "unliedFprojectcount": unliedFprojectcount,
        "unlikedbookscount": unlikedbookscount,
        "unlikedeventscount": unlikedeventscount,
        "unlikedmeetingcount": unlikedmeetingcount,
        "unlikedrulescount":unlikedrulescount
    };



       static Future<GetDashboardCount> getValues(String meth)async{
    Responce res = Responce();
  //  res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
    Map<String, dynamic> json = {};

    if(res.resCode! >= 200 && res.resCode! <=210){
      json  = jsonDecode(res.responceBody!);
    }
    return GetDashboardCount.fromJson(json,res,);
  }

}
