// To parse this JSON data, do
//
//     final subscriptionViewPost = subscriptionViewPostFromJson(jsonString);

import 'dart:convert';
import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';

class SubscriptionViewPost {
    int ?id;
    int ?isActive;

    int ?stcode;
    String? resmsg;

    SubscriptionViewPost({
        required this.id,
        required this.isActive,
        this.resmsg,
         this.stcode
    });

    factory SubscriptionViewPost.fromJson(Map<String, dynamic> json,Responce res) {
      if(res.resCode!>= 200 && res.resCode!<=210){
        return SubscriptionViewPost(
        id: json["id"],
        isActive: json["isActive"],
         resmsg: null, stcode: res.resCode!,
    );
      }else {
        return SubscriptionViewPost(
        id: null,
        isActive: null,
         resmsg: res.responceBody!, stcode: res.resCode!,
    );
      }
       

    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "isActive": isActive,
    };


         static Future<SubscriptionViewPost> putValues(String meth,String token,SubscriptionViewPost postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
   
    res = await ServicePutBody.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return SubscriptionViewPost.fromJson(jsons,res);
  }
}
