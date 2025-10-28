// ignore_for_file: unused_local_variable, unnecessary_new, prefer_interpolation_to_compose_strings

import 'dart:developer';
import 'dart:convert';
import '../../../Service/ServicePost.dart';
import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';

class RulesPost {
  int id;
  int periodId;
  String title;
  String description;
  int rulesTypeId;
  int createBy;
  String createdOn;
  int updateBy;
  String updateOn;
  String tags;

  String ?errorMsg;
  int? stCode ; 

  RulesPost({
    required this.id,
    required this.periodId,
    required this.title,
    required this.description,
    required this.rulesTypeId,
    required this.createBy,
    required this.createdOn,
    required this.updateBy,
    required this.updateOn,
    required this.tags,
     this.errorMsg,
     this.stCode
  });

      static Future<RulesPost> getValues(String meth,String token,RulesPost databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  databook.toJson();
   // log("body: "+body.toString());
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return RulesPost.fromJson(jsons,res);
  }


      static Future<RulesPost> putValues(String meth,String token,RulesPost databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
       var body =  databook.toJson();
    log("body: "+body.toString());
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return RulesPost.fromJson(jsons,res);
  }

  factory RulesPost.fromJson(Map<String, dynamic> json,Responce res) {
    return RulesPost(
      id: json['id'],
      periodId: json['periodId'],
      title: json['title'],
      description: json['description'],
      rulesTypeId: json['rulesTypeId'],
      createBy: json['createBy'],
      createdOn: json['createdOn'],
      updateBy: json['updateBy'],
      updateOn: json['updateOn'],
      tags: json['tags'],
      errorMsg: res.responceBody!,
      stCode: res.resCode!
    );
  }

   Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "bookTypeId": rulesTypeId,
        "createBy": createBy,
        "createdOn": createdOn.toString(),
        "updateBy": updateBy,
        "updateOn": updateOn.toString(),
        "tags": tags,
    };
}