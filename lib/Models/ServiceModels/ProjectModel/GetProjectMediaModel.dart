// To parse this JSON data, do
//
//     final projectMediaMap = projectMediaMapFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class ProjectMediaApi{

List<ProjectMediaMap> ?Projectlist;
    String? errorMsg;
    int? stcode;
ProjectMediaApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<ProjectMediaApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return ProjectMediaApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory ProjectMediaApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<ProjectMediaMap> dataList =
          list.map((data) => ProjectMediaMap.fromJson(data)).toList();

    if(dataList.isEmpty){
 return  ProjectMediaApi(
        Projectlist:null,
        stcode: code,
        errorMsg: 'No data found..!!'
    );
    }else {
       return  ProjectMediaApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }
  
      }
      else{
      return  ProjectMediaApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}

class ProjectMediaMap extends MediaFiles{
    int id;
    int projectId;
    int isSelected;
    bool isActive;

    ProjectMediaMap({
        required this.id,
        required this.projectId,
        required super.mediaType,
        required super.mediaUrl,
        required this.isActive,
       required this.isSelected
    });

    factory ProjectMediaMap.fromJson(Map<String, dynamic> json) => ProjectMediaMap(
        id: json["id"],
        projectId: json["projectId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
        isSelected: 0
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
    };
}
