// To parse this JSON data, do
//
//     final getAllMeetingType = getAllMeetingTypeFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetMeetingtypeApi{

List<GetAllMeetingType> ?Projectlist;
    String? errorMsg;
    int? stcode;
GetMeetingtypeApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

    static Future<GetMeetingtypeApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return GetMeetingtypeApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetMeetingtypeApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<GetAllMeetingType> dataList =
          list.map((data) => GetAllMeetingType.fromJson(data)).toList();

    if(dataList.isEmpty){
 return  GetMeetingtypeApi(
        Projectlist:null,
        stcode: code,
        errorMsg: 'No data found..!!'
    );
    }else {
       return  GetMeetingtypeApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }}
      else{
      return  GetMeetingtypeApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );}
}}


class GetAllMeetingType {
    int id;
    String meetingDescription;

    GetAllMeetingType({
        required this.id,
        required this.meetingDescription,
    });

    factory GetAllMeetingType.fromJson(Map<String, dynamic> json) => GetAllMeetingType(
        id: json["id"],
        meetingDescription: json["meetingDescription"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingDescription": meetingDescription,
    };
    
}
