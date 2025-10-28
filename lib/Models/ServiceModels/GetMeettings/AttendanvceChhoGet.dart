// To parse this JSON data, do
//
//     final attendanceChoosedGet = attendanceChoosedGetFromJson(jsonString);

import 'dart:convert';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class AttendanceChoosedGetApi{

List<AttendanceChoosedGet> ?Projectlist;
    String? errorMsg;
    int? stcode;
AttendanceChoosedGetApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<AttendanceChoosedGetApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,res.responceBody!);
      return AttendanceChoosedGetApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory AttendanceChoosedGetApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
    if(list.isNotEmpty){
        List<AttendanceChoosedGet> dataList =
          list.map((data) => AttendanceChoosedGet.fromJson(data)).toList();
    
       return  AttendanceChoosedGetApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }else{
       return  AttendanceChoosedGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
    }
      }
      else{
      return  AttendanceChoosedGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}
class AttendanceChoosedGet {
    int id;
    int meetingId;
    int memberId;
    int isActive;
    String updatedOn;
    dynamic meeting;

    AttendanceChoosedGet({
        required this.id,
        required this.meetingId,
        required this.memberId,
        required this.isActive,
        required this.updatedOn,
        required this.meeting,
    });

    factory AttendanceChoosedGet.fromJson(Map<String, dynamic> json) => AttendanceChoosedGet(
        id: json["id"],
        meetingId: json["meetingId"],
        memberId: json["memberId"],
        isActive: json["isActive"],
        updatedOn: json["updatedOn"],
        meeting: json["meeting"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "memberId": memberId,
        "isActive": isActive,
        "updatedOn": updatedOn.toString(),
        "meeting": meeting,
    };
}
