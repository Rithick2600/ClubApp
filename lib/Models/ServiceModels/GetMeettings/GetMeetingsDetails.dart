// To parse this JSON data, do
//
//     final getMeetingMembersDetails = getMeetingMembersDetailsFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetMeetingMembersDetails {
    AttendCounts ?attendCounts;
    List<Memberlist>? memberlist;
    String ?resmsg;
    int ?stCode;

    GetMeetingMembersDetails({
        required this.attendCounts,
        required this.memberlist,
        required this.resmsg,
        required this.stCode
    });

    factory GetMeetingMembersDetails.fromJson(Responce res ) {
      if(res.resCode! >= 200 && res.resCode! <= 210){
        Map<String, dynamic> jsons = json.decode(res.responceBody!);
        return GetMeetingMembersDetails(
        attendCounts:jsons["attendCounts"]==null?null: AttendCounts.fromJson(jsons["attendCounts"]),
        memberlist: List<Memberlist>.from(jsons["memberlist"].map((x) => Memberlist.fromJson(x))),
        resmsg: res.responceBody,
        stCode: res.resCode
    );
      }else{
       return GetMeetingMembersDetails(
        attendCounts: null,
        memberlist: null,
          resmsg: res.responceBody,
        stCode: res.resCode
    );
      }
    }

    Map<String, dynamic> toJson() => {
        "attendCounts": attendCounts!.toJson(),
        "memberlist": List<dynamic>.from(memberlist!.map((x) => x.toJson())),
    };


       static Future<GetMeetingMembersDetails> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return GetMeetingMembersDetails.fromJson(res);
  }
}

class AttendCounts {
    int meetingcount;
    int vegpreferancecount;
    int nonvegpreferanceCount;

    AttendCounts({
        required this.meetingcount,
        required this.vegpreferancecount,
        required this.nonvegpreferanceCount,
    });

    factory AttendCounts.fromJson(Map<String, dynamic> json) => AttendCounts(
        meetingcount: json["meetingcount"],
        vegpreferancecount: json["vegpreferancecount"],
        nonvegpreferanceCount: json["nonvegpreferanceCount"],
    );

    Map<String, dynamic> toJson() => {
        "meetingcount": meetingcount,
        "vegpreferancecount": vegpreferancecount,
        "nonvegpreferanceCount": nonvegpreferanceCount,
    };
}

class Memberlist {
    String meetingmemberlist;
    String prefreance;
    Memberlist({
        required this.meetingmemberlist,
        required this.prefreance
    });

    factory Memberlist.fromJson(Map<String, dynamic> json) => Memberlist(
        meetingmemberlist: json["meetingmemberlist"],
        prefreance: json['prefreance'].toString()
    );

    Map<String, dynamic> toJson() => {
        "meetingmemberlist": meetingmemberlist,
    };
}
