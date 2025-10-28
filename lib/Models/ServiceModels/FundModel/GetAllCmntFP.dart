// To parse this JSON data, do
//
//     final fundPAllCmt = fundPAllCmtFromJson(jsonString);

import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class FundPCmtApi{

List<FundPAllCmt> ?projectlist;
    String? errorMsg;
    int? stcode;
FundPCmtApi({
  required this.projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<FundPCmtApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return FundPCmtApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory FundPCmtApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<FundPAllCmt> dataList =
          list.map((data) => FundPAllCmt.fromJson(data)).toList();

   return  FundPCmtApi(
        projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
      }
      else{
      return  FundPCmtApi(
        projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}
class FundPAllCmt {
    FprojectCommentsMap fprojectCommentsMap;
    String commandedbyName;

    FundPAllCmt({
        required this.fprojectCommentsMap,
        required this.commandedbyName,
    });

    factory FundPAllCmt.fromJson(Map<String, dynamic> json) => FundPAllCmt(
        fprojectCommentsMap: FprojectCommentsMap.fromJson(json["fprojectCommentsMap"]),
        commandedbyName: json["commandedbyName"],
    );

    Map<String, dynamic> toJson() => {
        "fprojectCommentsMap": fprojectCommentsMap.toJson(),
        "commandedbyName": commandedbyName,
    };
}

class FprojectCommentsMap {
    int id;
    int projectId;
    int memberId;
    String comments;
    String sentTs;
    int replyToCommentId;

    FprojectCommentsMap({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.comments,
        required this.sentTs,
        required this.replyToCommentId,
    });

    factory FprojectCommentsMap.fromJson(Map<String, dynamic> json) => FprojectCommentsMap(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "memberId": memberId,
        "comments": comments,
        "sentTs": sentTs.toString(),
        "replyToCommentId": replyToCommentId,
    };

    
}
