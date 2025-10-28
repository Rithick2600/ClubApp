// To parse this JSON data, do
//
//     final fundPostCmt = fundPostCmtFromJson(jsonString);


// ignore_for_file: unnecessary_new

import 'dart:convert';

import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/ServicePost.dart';


class FundPostCmt {
    int ?id;
    int? projectId;
    int ?memberId;
    String? comments;
    String? sentTs;
    int ?replyToCommentId;

    int? stcode;
    String ?msg;

    FundPostCmt({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.comments,
        required this.sentTs,
        required this.replyToCommentId,
        this.msg,
        this.stcode

    });

          static Future<FundPostCmt> getValues(String meth,
        String token,
        FundPostCmt postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return FundPostCmt.fromJson(jsons,res);
  }

    factory FundPostCmt.fromJson(Map<String, dynamic> json, Responce res) {
      if(res.resCode!>=200 && res.resCode!<=210){
        return FundPostCmt(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
        msg: res.responceBody,
        stcode: null
    );
      }
      else{
        return FundPostCmt(
        id: null,
        projectId: null,
        memberId: null,
        comments:null,
        sentTs: null,
        replyToCommentId: null,
        msg: res.responceBody,
        stcode: res.resCode
    );
      }
       
    } 

    Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "memberId": memberId,
        "comments": comments,
        "sentTs": sentTs.toString(),
        "replyToCommentId": replyToCommentId,
    };
}
