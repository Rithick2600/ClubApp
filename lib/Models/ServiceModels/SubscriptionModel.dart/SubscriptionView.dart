// To parse this JSON data, do
//
//     final subscriptionViewGet = subscriptionViewGetFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class SubscriptionViewGetApi{

List<SubscriptionViewGet> ?Projectlist;
    String? errorMsg;
    int? stcode;
SubscriptionViewGetApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<SubscriptionViewGetApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return SubscriptionViewGetApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory SubscriptionViewGetApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<SubscriptionViewGet> dataList =
          list.map((data) => SubscriptionViewGet.fromJson(data)).toList();
    if(dataList.isEmpty){
 return  SubscriptionViewGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: "No data found"
    );
    }else{
 return  SubscriptionViewGetApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }
  
      }
      else{
      return  SubscriptionViewGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}
class SubscriptionViewGet {
    int id;
    int isActive;

    SubscriptionViewGet({
        required this.id,
        required this.isActive,
    });

    factory SubscriptionViewGet.fromJson(Map<String, dynamic> json) => SubscriptionViewGet(
        id: json["id"],
        isActive: json["isActive"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "isActive": isActive,
    };
}
