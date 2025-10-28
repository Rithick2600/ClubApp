// To parse this JSON data, do
//
//     final foodChoosedGet = foodChoosedGetFromJson(jsonString);


import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class FooodChsGetApi{

List<FoodChoosedGet> ?Projectlist;
    String? errorMsg;
    int? stcode;
FooodChsGetApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<FooodChsGetApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return FooodChsGetApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory FooodChsGetApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;

    if(list.isNotEmpty){
       List<FoodChoosedGet> dataList =
          list.map((data) => FoodChoosedGet.fromJson(data)).toList();

   return  FooodChsGetApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }else{
       return  FooodChsGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
    }
     
      }
      else{
      return  FooodChsGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}
class FoodChoosedGet {
    int id;
    int meetingId;
    int memberId;
    String preference;
    DateTime updatedOn;
    dynamic meeting;

    FoodChoosedGet({
        required this.id,
        required this.meetingId,
        required this.memberId,
        required this.preference,
        required this.updatedOn,
        required this.meeting,
    });

    factory FoodChoosedGet.fromJson(Map<String, dynamic> json) => FoodChoosedGet(
        id: json["id"],
        meetingId: json["meetingId"],
        memberId: json["memberId"],
        preference: json["preference"],
        updatedOn: DateTime.parse(json["updatedOn"]),
        meeting: json["meeting"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "memberId": memberId,
        "preference": preference,
        "updatedOn": updatedOn.toIso8601String(),
        "meeting": meeting,
    };
}
