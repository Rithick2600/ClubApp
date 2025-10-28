// To parse this JSON data, do
//
//     final projectPostView = projectPostViewFromJson(jsonString);


import 'dart:convert';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class ProjectPostView {
    int ?id;
    int ?projectId;
    int ?memberId;
    String? likedOn;

    int ?stcode;
    String? msg;

    ProjectPostView({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.likedOn,
        this.msg,
        this.stcode
    });

    static Future<ProjectPostView> getValues(String meth,
        String token,
        ProjectPostView postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
      if(res.responceBody ==  "ProjectalreadyLiked"){
        jsons ={};
      }else
      {
         jsons = jsonDecode(res.responceBody!);
      }

    
    }
   return ProjectPostView.fromJson(jsons,res);
  }
    factory ProjectPostView.fromJson(Map<String, dynamic> json, Responce res) {
      if(res.resCode! >= 200 && res.resCode! <= 210){
      return  ProjectPostView(
        id: json["id"],
        projectId: json["ProjectId"],
        memberId: json["memberId"],
        likedOn:json["likedOn"],
        stcode: res.resCode,
        msg: null
    );
      }else{
        return ProjectPostView(
        id: json["id"],
        projectId: json["ProjectId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
        stcode: res.resCode,
        msg: res.responceBody
    );
      }


    } 

    Map<String, dynamic> toJson() => {
        "id": id,
        "ProjectId": projectId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
    };
}
