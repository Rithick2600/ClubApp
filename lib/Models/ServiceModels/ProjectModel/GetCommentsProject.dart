// To parse this JSON data, do
//
//     final projectGetCmt = projectGetCmtFromJson(jsonString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import '../../../Service/ServiceGet.dart';

class ProjectCmtApi {
  List<ProjectGetCmt>? projectcmtlist;
  String? errorMsg;
  int? stcode;
  ProjectCmtApi(
      {required this.projectcmtlist,
      required this.errorMsg,
      required this.stcode});

  static Future<ProjectCmtApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return ProjectCmtApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory ProjectCmtApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<ProjectGetCmt> dataList =
          list.map((data) => ProjectGetCmt.fromJson(data)).toList();

      if (dataList.isEmpty) {
        return ProjectCmtApi(
            projectcmtlist: null, stcode: code, errorMsg: 'No data found..!!');
      } else {
        return ProjectCmtApi(
            projectcmtlist: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return ProjectCmtApi(projectcmtlist: null, stcode: code, errorMsg: resp);
    }
  }
}

class ProjectGetCmt {
  ProjectCommentsMap? projectCommentsMap;
  String? commandBy;

  String? errorMsg;
  int? stcode;

  ProjectGetCmt({
    required this.projectCommentsMap,
    required this.commandBy,
    // this.errorMsg,
    // this.stcode
  });

  factory ProjectGetCmt.fromJson(Map<String, dynamic> json) {
    //, Responce res
    //  if(res.resCode! >= 200 && res.resCode! <= 210){
    return ProjectGetCmt(
      projectCommentsMap:
          ProjectCommentsMap.fromJson(json["projectCommentsMap"]),
      commandBy: json["commandBy"],
      // errorMsg: null,
      // stcode: res.resCode,
    );
    //  }else {
    //   return ProjectGetCmt(
    //     projectCommentsMap:null,
    //     commandBy: null,
    //     errorMsg: res.responceBody,
    //     stcode: res.resCode,
    // );
    //  }
  }

  Map<String, dynamic> toJson() => {
        "projectCommentsMap": projectCommentsMap!.toJson(),
        "commandBy": commandBy,
      };
}

class ProjectCommentsMap {
  int id;
  int projectId;
  int memberId;
  String comments;
  String sentTs;
  int replyToCommentId;

  ProjectCommentsMap({
    required this.id,
    required this.projectId,
    required this.memberId,
    required this.comments,
    required this.sentTs,
    required this.replyToCommentId,
  });

  factory ProjectCommentsMap.fromJson(Map<String, dynamic> json) =>
      ProjectCommentsMap(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        comments: json["comments"],
        sentTs: json["sentTs"],
        replyToCommentId: json["replyToCommentId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "memberId": memberId,
        "comments": comments,
        "sentTs": sentTs.toString(),
        "replyToCommentId": replyToCommentId,
      };
}
