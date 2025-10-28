// To parse this JSON data, do
//
//     final postMeetingbyDesign = postMeetingbyDesignFromJson(jsonString);


import 'dart:convert';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';



class PostMembersByDeisgn {
    PostMeetingbyDesign postMeetingbyDesign;
    
    PostMembersByDeisgn({
        required this.postMeetingbyDesign,
    });

           static Future<PostMeetingbyDesign> putValues(String meth,String token,PostMeetingbyDesign postMembersByDeisgn)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postMembersByDeisgn.toJson();
   
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return PostMeetingbyDesign.fromJson(jsons,res);
  }
}
class PostMeetingbyDesign {
    int? id;
    int? stcode;
    PostMeetingbyDesign({
        required this.id,
        required this.stcode
    });

    factory PostMeetingbyDesign.fromJson(Map<String, dynamic> json, Responce res){
     if(res.resCode! >=200 && res.resCode! <=210){
 return  PostMeetingbyDesign(
        id: json["id"],
        stcode: res.resCode
    );
     }else{
 return  PostMeetingbyDesign(
        id: null,
        stcode: res.resCode
    );
     }
     
    }

    Map<String, dynamic> toJson() => {
        "id": id,
    };
}
