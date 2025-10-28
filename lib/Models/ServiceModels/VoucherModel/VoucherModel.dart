// To parse this JSON data, do
//
//     final VoucherMediaUrlPost = VoucherMediaUrlPostFromJson(jsonString);

import 'dart:convert';
import '../ResPonceModel.dart';
import '../../../Service/ServicePost.dart';


class VoucherMediaDtos {
    int? id;
    int? projectId;
    int? mediaType;
    String? mediaUrl;
    bool? isActive;
 String ?formFiles;
    String? medianame;
    int? rescode;
    String? resmeg;

    VoucherMediaDtos({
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

       static Future<VoucherMediaDtos> getValues(String meth,String token,VoucherMediaDtos postmembers)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postmembers.toJson();
   
    res = await ServicePost.callApi(meth,token ,body);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return VoucherMediaDtos.fromJson(jsons,res);
  }


    factory VoucherMediaDtos.fromJson(Map<String, dynamic> json,Responce res){
      if(res.resCode! >= 200 && res.resCode! <=210){
        return VoucherMediaDtos(
          id: json['id'],
        projectId: json["projectId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
        rescode: res.resCode,
        resmeg: res.responceBody
    );
      }else{
       return VoucherMediaDtos(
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
        "voucherId": projectId,
        "mediaType":mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
    };



}


