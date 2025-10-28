// To parse this JSON data, do
//
//     final getDesignations = getDesignationsFromJson(jsonString);


import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';

class GetDesignationsApi{

List<GetDesignations> ?Projectlist;
    String? errorMsg;
    int? stcode;
GetDesignationsApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

    static Future<GetDesignationsApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return GetDesignationsApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetDesignationsApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<GetDesignations> dataList =
          list.map((data) => GetDesignations.fromJson(data)).toList();

    if(dataList.isEmpty){
 return  GetDesignationsApi(
        Projectlist:null,
        stcode: code,
        errorMsg: 'No data found..!!'
    );
    }else {
       return  GetDesignationsApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }}
      else{
      return  GetDesignationsApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );}
}}


class GetDesignations {
    int id;
    String designation;

    GetDesignations({
        required this.id,
        required this.designation,
    });

    factory GetDesignations.fromJson(Map<String, dynamic> json) => GetDesignations(
        id: json["id"],
        designation: json["designation"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "designation": designation,
    };
}
