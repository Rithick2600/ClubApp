// ignore_for_file: unused_local_variable, unnecessary_new, prefer_interpolation_to_compose_strings

import 'dart:developer';
import 'dart:convert';
import '../../../Service/ServicePost.dart';
import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';

class BookPost {
  int id;
  int periodId;
  String title;
  String description;
  int bookTypeId;
  int createBy;
  String createdOn;
  int updateBy;
  String updateOn;
  String tags;

  String ?errorMsg;
  int? stCode ; 

  BookPost({
    required this.id,
    required this.periodId,
    required this.title,
    required this.description,
    required this.bookTypeId,
    required this.createBy,
    required this.createdOn,
    required this.updateBy,
    required this.updateOn,
    required this.tags,
     this.errorMsg,
     this.stCode
  });

      static Future<BookPost> getValues(String meth,String token,BookPost databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  databook.toJson();
   // log("body: "+body.toString());
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return BookPost.fromJson(jsons,res);
  }


      static Future<BookPost> putValues(String meth,String token,BookPost databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
       var body =  databook.toJson();
    log("body: "+body.toString());
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return BookPost.fromJson(jsons,res);
  }

  factory BookPost.fromJson(Map<String, dynamic> json,Responce res) {
    return BookPost(
      id: json['id'],
      periodId: json['periodId'],
      title: json['title'],
      description: json['description'],
      bookTypeId: json['bookTypeId'],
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
        "bookTypeId": bookTypeId,
        "createBy": createBy,
        "createdOn": createdOn.toString(),
        "updateBy": updateBy,
        "updateOn": updateOn.toString(),
        "tags": tags,
    };
}