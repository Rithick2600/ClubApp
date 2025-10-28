// To parse this JSON data, do
//
//     final projectByPidm = projectByPidmFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class ProjectApi{

List<ProjectByPidm> ?Projectlist;
    String? errorMsg;
    int? stcode;
ProjectApi({
  required this.Projectlist,
  required this.errorMsg,
  required this.stcode
});

       static Future<ProjectApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return ProjectApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory ProjectApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<ProjectByPidm> dataList =
          list.map((data) => ProjectByPidm.fromJson(data)).toList();
    if(dataList.isEmpty){
return  ProjectApi(
        Projectlist:null,
        stcode: code,
        errorMsg: "No project to show now..! "
    );
    }else{
      return  ProjectApi(
        Projectlist:dataList,
        stcode: code,
        errorMsg: null
    );
    }}
      else{
      return  ProjectApi(
        Projectlist:null,
        stcode: code,
        errorMsg: resp
    );}
}}

class ProjectByPidm {
    int id;
    int periodId;
    String title;
    String subTitile;
    String description;
    String projectDt;
    int createdBy;
    String createdOn;
    int updatedBy;
    String updatedOn;
    int commentsCnt;
    int viewCnt;
    String createdByName;
    int viewedByMember;
    int likecount;
    int likedbymember;
    double amount;
    String noofBeneficials;
    int fprojectId;
    String month;
    ProjectByPidm({
        required this.id,
        required this.periodId,
        required this.title,
        required this.description,
        required this.projectDt,
        required this.createdBy,
        required this.createdOn,
        required this.updatedBy,
        required this.updatedOn,
        required this.commentsCnt,
        required this.viewCnt,
        required this.createdByName,
        required this.viewedByMember,
        required this.likecount,
        required this.likedbymember,
        required this.amount,
        required this.noofBeneficials,
        required this.fprojectId,
        required this.month,
        required this.subTitile
    });

    factory ProjectByPidm.fromJson(Map<String, dynamic> json) => ProjectByPidm(
        id: json["id"],
        periodId: json["period_Id"],
        title: json["title"],
        subTitile: json['subTitile']??'',
        description: json["description"],
        projectDt: json["projectDt"],
        createdBy: json["createdBy"],
        createdOn: json["createdOn"],
        updatedBy: json["updatedBy"],
        updatedOn:json["updatedOn"],
        commentsCnt: json["commentsCnt"]??0,
        viewCnt: json["viewCnt"]??0,
        createdByName: json["createdByName"]??'',
        viewedByMember:json["viewedByMember"],
        likecount: json["likecount"]??0,
        likedbymember: json["likedbymember"]??0, 
        amount: json["amount"]??0, 
        noofBeneficials:json["noOfBenificieries"]?? '',
        fprojectId: json["fprojectId"]??0,
        month:Config.getMonthName(json['projectDt'])
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "period_Id": periodId,
        "title": title,
        "description": description,
        "projectDt": projectDt.toString(),
        "createdBy": createdBy,
        "createdOn": createdOn.toString(),
        "updatedBy": updatedBy,
        "updatedOn": updatedOn.toString(),
        "commentsCnt": commentsCnt,
        "viewCnt": viewCnt,
        "createdByName": createdByName,
    };
}
