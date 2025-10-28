// To parse this JSON data, do
//
//     final patchDesign = patchDesignFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePatch.dart';
import '../../../Service/ServicePost.dart';
import '../../../Service/ServicePutBody.dart';
import '../ResPonceModel.dart';

PatchDesign patchDesignFromJson(String str) => PatchDesign.fromJson(json.decode(str));

String patchDesignToJson(PatchDesign data) => json.encode(data.toJson());

class PatchDesign {
    int designationId;
    int meetings;
    int isActive;

    PatchDesign({
        required this.designationId,
        required this.meetings,
        required this.isActive,
    });

    factory PatchDesign.fromJson(Map<String, dynamic> json) => PatchDesign(
        designationId: json["designationId"],
        meetings: json["meetings"],
        isActive: json["isActive"],
    );

    Map<String, dynamic> toJson() => {
        "designationId": designationId,
       // "meetings": meetings,
        "isActive": isActive,
    };


           static Future<Responce> putValues(String meth,String token,PatchDesign postmembers)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  postmembers.toJson();
   
    res = await ServicePatchwithBody.callApi(meth,token ,body);
   return res;
  }
}

