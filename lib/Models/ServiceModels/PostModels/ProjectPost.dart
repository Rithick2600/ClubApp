// To parse this JSON data, do
//
//     final projectPost = projectPostFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Service/ServicePutBody.dart';

import '../ResPonceModel.dart';
import '../../../Service/ServicePost.dart';

class ProjectPost {
    int ?id;
    int ?periodId;
    String? title;
    String? subtitle;
    String? description;
    String? projectDt;
    int ?createdBy;
    String? createdOn;
    int ?updatedBy;
    String? updatedOn;
    String? errorMsg;
    int? rescode;
    double? amount; 
    String? noofBeneficials; 
    int ? fprojectId;
    ProjectPost({
        required this.id,
        required this.periodId,
        required this.title,
        required this.description,
        required this.subtitle,
        required this.projectDt,
        required this.createdBy,
        required this.createdOn,
        required this.updatedBy,
        required this.updatedOn,
        this.errorMsg,
        this.rescode,
        required this.amount,
        required this.noofBeneficials,
        required this.fprojectId
    });

    static Future<ProjectPost> getValues(String meth,String token,ProjectPost postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return ProjectPost.fromJson(jsons,res);
  }

        static Future<ProjectPost> updateValue(String meth,String token,ProjectPost postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   print("Update Project::"+postmembers.toJson().toString());
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return ProjectPost.fromJson(jsons,res);
  }

    factory ProjectPost.fromJson(Map<String, dynamic> json, Responce res ){
      if(res.resCode! >= 200 && res.resCode! <= 210  ){
        return ProjectPost(
        id: json["id"],
        periodId: json["periodId"],
        title: json["title"],
        subtitle: json['subTitile'],
        description: json["description"],
        projectDt: json["projectDt"],
        createdBy: json["createdBy"],
        createdOn: json["createdOn"],
        updatedBy: json["updatedBy"],
        updatedOn: json["updatedOn"],
        errorMsg:null,
        rescode: res.resCode ,
        amount: json["Amount"],
        noofBeneficials: json["noOfBenificieries"],
        fprojectId: json["fprojectId"],
    );

      }else {
        return ProjectPost(
        id: null,
        periodId: null,
        title: null,
        description: null,
        projectDt: null,
        createdBy: null,
        createdOn: null,
        updatedBy:null,
        updatedOn: null,
        subtitle:null,
        errorMsg:res.responceBody,
        rescode: res.resCode,
        amount: null,
        noofBeneficials: null,
        fprojectId: null
    );

      }
    } 
    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "subTitile":subtitle,
        "description": description,
        "projectDt": projectDt.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "amount":amount,
        "subtitle": subtitle,
        "noOfBenificieries":noofBeneficials,
        "fprojectId": fprojectId
    };
}

class ProjectMediaDtos {
    int? id;
    int? projectId;
    int? mediaType;
    String? mediaUrl;
    bool? isActive;
 String ?formFiles;
    String? medianame;
    int? rescode;
    String? resmeg;

    ProjectMediaDtos({
      required this.id,
        required this.projectId,
        required this.mediaType,
        required this.mediaUrl,
        required this.isActive,
        required this.rescode,
        required this.resmeg,
         this.formFiles,
         this.medianame,
    });

       static Future<ProjectMediaDtos> getValues(String meth,String token,ProjectMediaDtos postmembers)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return ProjectMediaDtos.fromJson(jsons,res);
  }


    factory ProjectMediaDtos.fromJson(Map<String, dynamic> json,Responce res){
      if(res.resCode! >= 200 && res.resCode! <=210){
        return ProjectMediaDtos(
          id: json['id'],
        projectId: json["projectId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
        rescode: res.resCode,
        resmeg: res.responceBody
    );
      }else{
       return ProjectMediaDtos(
        id: null,
        projectId: null,
        mediaType: null,
        mediaUrl: null,
        isActive: null,
        rescode: res.resCode,
        resmeg: res.responceBody
    );
      }
    } 

    Map<String, dynamic> toJson() => {
      "id":id,
        "projectId": projectId,
        "mediaType":mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
        // "formFiles": formFiles,
        // "projectMediaName": medianame,
    };



}


