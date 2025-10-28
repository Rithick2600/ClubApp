// To parse this JSON data, do
//
//     final getPanDetailsBUser = getPanDetailsBUserFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetPanDetailsBUserApi{

List<GetPanDetailsBUser> ?Projectlist;
    String? errorMsg;
    int? stcode;
GetPanDetailsBUserApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

    static Future<GetPanDetailsBUserApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return GetPanDetailsBUserApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetPanDetailsBUserApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<GetPanDetailsBUser> dataList =
          list.map((data) => GetPanDetailsBUser.fromJson(data)).toList();

    if(dataList.isEmpty){
 return  GetPanDetailsBUserApi(
        Projectlist:null,
        stcode: code,
        errorMsg: 'No data found..!!'
    );
    }else {
       return  GetPanDetailsBUserApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }}
      else{
      return  GetPanDetailsBUserApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );}
}}

class GetPanDetailsBUser {
    int id;
    String pan;
    String firstName;
    String middleName;
    String lastName;
    String aadharNo;
    int ispanorAdhar;

    GetPanDetailsBUser({
        required this.id,
        required this.pan,
        required this.firstName,
        required this.middleName,
        required this.lastName,
        required this.aadharNo,
        required this.ispanorAdhar
    });

    factory GetPanDetailsBUser.fromJson(Map<String, dynamic> json) => GetPanDetailsBUser(
        id: json["id"]??0,
        pan: json["pan"]??'',
        firstName: json["firstName"]??'',
        middleName: json["middleName"]??'',
        lastName: json["lastName"]??'',
        aadharNo: json['aadharNo']??'',
        ispanorAdhar: json['ispanorAdhar']??0
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "pan": pan,
        "firstName": firstName,
        "middleName": middleName,
        "lastName": lastName,
        "aadharNo":aadharNo,
        "ispanorAdhar":ispanorAdhar
    };
}
