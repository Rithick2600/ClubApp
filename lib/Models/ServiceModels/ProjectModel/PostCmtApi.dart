// To parse this JSON data, do
//
//     final projectPostCmt = projectPostCmtFromJson(jsonString);


// ignore_for_file: unnecessary_new

import 'dart:convert';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class ProjectPostCmt {
    int? id;
    int? projectId;
    int? memberId;
    String ?comments;
    String ?sentTs;
    int ?replyToCommentId;

    int ?stcode;
    String ?msg;

    ProjectPostCmt({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.comments,
        required this.sentTs,
        required this.replyToCommentId,
        this.msg,
        this.stcode
    });

        static Future<ProjectPostCmt> getValues(String meth,
        String token,
        ProjectPostCmt postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return ProjectPostCmt.fromJson(jsons,res);
  }

    factory ProjectPostCmt.fromJson(Map<String, dynamic> json, Responce res){
      if(res.resCode! >= 200 && res.resCode! <= 210)
      {
        return ProjectPostCmt(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
        stcode: res.resCode,
        msg: null,
    );
      }
      else
      {
       return ProjectPostCmt(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
        stcode: res.resCode,
        msg: res.responceBody,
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
