// To parse this JSON data, do
//
//     final getMeetingAllCmt = getMeetingAllCmtFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetMeetCmtApi{

List<GetMeetingAllCmt> ?Projectlist;
    String? errorMsg;
    int? stcode;
GetMeetCmtApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<GetMeetCmtApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return GetMeetCmtApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetMeetCmtApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<GetMeetingAllCmt> dataList =
          list.map((data) => GetMeetingAllCmt.fromJson(data)).toList();

   return  GetMeetCmtApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
      }
      else{
      return  GetMeetCmtApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}

class GetMeetingAllCmt {
    int id;
    int memberId;
    int meetingId;
    String comments;
    String sentTs;
    int replyToCommentId;
    String commandedByName;

    GetMeetingAllCmt({
        required this.id,
        required this.memberId,
        required this.meetingId,
        required this.comments,
        required this.sentTs,
        required this.replyToCommentId,
        required this.commandedByName,
    });

    factory GetMeetingAllCmt.fromJson(Map<String, dynamic> json) => GetMeetingAllCmt(
        id: json["id"],
        memberId: json["memberId"],
        meetingId: json["meetingId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
        commandedByName: json["commandedByName"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "memberId": memberId,
        "meetingId": meetingId,
        "comments": comments,
        "sentTs": sentTs.toString(),
        "replyToCommentId": replyToCommentId,
        "commandedByName": commandedByName,
    };
}
