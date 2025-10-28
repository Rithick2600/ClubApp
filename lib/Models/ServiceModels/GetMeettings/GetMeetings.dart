// To parse this JSON data, do
//
//     final meetingByPidm = meetingByPidmFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class MeetingGetApi{

List<MeetingByPidm> ?Projectlist;
    String? errorMsg;
    int? stcode;
MeetingGetApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<MeetingGetApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return MeetingGetApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory MeetingGetApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;

    if(list.isNotEmpty){
       List<MeetingByPidm> dataList =
          list.map((data) => MeetingByPidm.fromJson(data)).toList();

   return  MeetingGetApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }
    else{
 return  MeetingGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
    }
     
      }
      else{
      return  MeetingGetApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}

class MeetingByPidm {
    int meetingMaster;
    int periodId;
    String title;
    int createdBy;
    String description;
    String createdOn;
    String meetingUrl;
    int meetingType;
    String venue;
    String meetingTs;
    String lastDtToReg;
    String theme;
    int meetingLikescount;
    int meetingCmdCount;
    String createdByName;
    String meetingMemberPreferance;
    List<MeetingMediaMap> meetingMediaMaps;
    List<MeetingFoodMaster> meetingFoodMasters;
    bool memetingviewed;
    String fromTime;
    String toTime;
    MeetingByPidm({
        required this.meetingMaster,
        required this.periodId,
        required this.title,
        required this.createdBy,
        required this.description,
        required this.createdOn,
        required this.meetingUrl,
        required this.meetingType,
        required this.venue,
        required this.meetingTs,
        required this.lastDtToReg,
        required this.theme,
        required this.meetingLikescount,
        required this.meetingCmdCount,
        required this.createdByName,
        required this.meetingMediaMaps,
        required this.meetingFoodMasters,
        required this.meetingMemberPreferance,
        required this.memetingviewed,
        required this.fromTime,
        required this.toTime
    });

    factory MeetingByPidm.fromJson(Map<String, dynamic> json) => MeetingByPidm(
        meetingMaster: json["meetingMaster"],
        periodId: json["periodId"],
        title: json["title"],
        createdBy: json["createdBy"],
        description: json["description"],
        createdOn: json["createdOn"],
        meetingUrl: json["meetingUrl"],
        meetingType: json["meetingType"],
        venue: json["venue"],
        meetingTs:json["meetingTs"],
        lastDtToReg: json["lastDtToReg"],
        theme: json["theme"],
        meetingLikescount: json["meetingLikescount"],
        meetingCmdCount: json["meetingCmdCount"],
        createdByName: json["createdByName"],
        meetingMemberPreferance:json['meetingMemberPreferance'].toString(),
        meetingMediaMaps: List<MeetingMediaMap>.from(json["meetingMediaMaps"].map((x) => MeetingMediaMap.fromJson(x))),
        meetingFoodMasters: List<MeetingFoodMaster>.from(json["meetingFoodMasters"].map((x) => MeetingFoodMaster.fromJson(x))),
        memetingviewed:json["memetingviewed"],
        fromTime: json["fromTime"].toString(),
        toTime: json['toTime'].toString()
    );

    Map<String, dynamic> toJson() => {
        "meetingMaster": meetingMaster,
        "periodId": periodId,
        "title": title,
        "createdBy": createdBy,
        "description": description,
        "createdOn": createdOn.toString(),
        "meetingUrl": meetingUrl,
        "meetingType": meetingType,
        "venue": venue,
        "meetingTs": meetingTs.toString(),
        "lastDtToReg": lastDtToReg.toString(),
        "theme": theme,
        "meetingLikescount": meetingLikescount,
        "meetingCmdCount": meetingCmdCount,
        "createdByName": createdByName,
        "meetingMediaMaps": List<dynamic>.from(meetingMediaMaps.map((x) => x)),
    };
}

class MeetingFoodMaster {
    int id;
    int meetingId;
    String foodPreferance;
    dynamic meeting;

    MeetingFoodMaster({
        required this.id,
        required this.meetingId,
        required this.foodPreferance,
        required this.meeting,
    });

    factory MeetingFoodMaster.fromJson(Map<String, dynamic> json) => MeetingFoodMaster(
        id: json["id"],
        meetingId: json["meetingId"],
        foodPreferance: json["foodPreferance"],
        meeting: json["meeting"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "foodPreferance": foodPreferance,
        "meeting": meeting,
    };
}

class MeetingMediaMap {
    int id;
    int meetingId;
    String mediaUrl;
    int mediaType;
    bool isActive;
    dynamic meeting;

  int isSelected;

    MeetingMediaMap({
        required this.id,
        required this.meetingId,
        required this.mediaUrl,
        required this.mediaType,
        required this.isActive,
        required this.meeting,
        required this.isSelected
    });

    factory MeetingMediaMap.fromJson(Map<String, dynamic> json) => MeetingMediaMap(
        id: json["id"],
        meetingId: json["meetingId"],
        mediaUrl: json["mediaUrl"],
        mediaType: json["mediaType"],
        isActive: json["isActive"],
        meeting: json["meeting"],
        isSelected: 0
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "mediaUrl": mediaUrl,
        "mediaType": mediaType,
        "isActive": isActive,
        "meeting": meeting,
    };
}
