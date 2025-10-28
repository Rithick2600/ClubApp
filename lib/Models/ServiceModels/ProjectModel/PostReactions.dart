// To parse this JSON data, do
//
//     final projectReactions = projectReactionsFromJson(jsonString);

// ignore_for_file: unnecessary_new

import 'dart:convert';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class ProjectReactions {
    int? id;
    int? projectId;
    int? memberId;
    int? isActive;
    String? updatedOn;

    int ?stcode;
    String? msg;

    ProjectReactions({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.isActive,
        required this.updatedOn,
         this.msg,
        
         this.stcode
    });

    factory ProjectReactions.fromJson(Map<String, dynamic> json,   Responce rest ) {
       if(rest.resCode!>= 200 && rest.resCode!<= 210){
        return ProjectReactions(
     
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        isActive: json["isActive"],
        updatedOn: json["updatedOn"],
        stcode: rest.resCode,
        msg: null
    );

      }else{
          return ProjectReactions(
        id: null,
        projectId: null,
        memberId: null,
        isActive:null,
        updatedOn: null,
        stcode: rest.resCode,
        msg: null
    );
      }
    } 
    Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "memberId": memberId,
        "isActive": isActive,
        "updatedOn": updatedOn.toString(),
    };

     static Future<ProjectReactions> getValues(String meth,
        String token,
        ProjectReactions postmembers)async{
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
   return ProjectReactions.fromJson(jsons,res);
  }
}
