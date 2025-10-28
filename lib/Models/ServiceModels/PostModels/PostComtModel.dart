// To parse this JSON data, do
//
//     final commentModel = commentModelFromJson(jsonString);


// ignore_for_file: unnecessary_new

import 'dart:convert';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class CommentModel {
    int? id;
    int ?projectId;
    int ?memberId;
    String ?comments;
    String? sentTs;
    int ?replyToCommentId;

    CommentModel({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.comments,
        required this.sentTs,
        required this.replyToCommentId,
    });

      static Future<CommentModel> getValues(String meth,String token,CommentModel postmembers)async{
      Responce res = new Responce();
      var body =  postmembers.toJson();
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return CommentModel.fromJson(jsons,res);
  }

    factory CommentModel.fromJson(Map<String, dynamic> json, Responce res) {
      if(res.resCode! >= 200 && res.resCode! <= 210 ){
        return CommentModel(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
    );
      }else{
        return CommentModel(
        id: null,
        projectId: null,
        memberId: null,
        comments: null,
        sentTs: null,
        replyToCommentId: null,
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
