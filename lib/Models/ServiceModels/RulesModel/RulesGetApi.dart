// To parse this jsons data, do
//
//     final BookServ = BookServFromjsons(jsonsString);


import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:flutter_quill/flutter_quill.dart';
import '../../../Service/GetJWTToken.dart';
import '../ResPonceModel.dart';

class RulesApi{

List<RulesByPidm> ?book;
    String? errorMsg;
    int? stcode;
RulesApi({
  required this.book,
  required this.errorMsg,
  required this.stcode
});

       static Future<RulesApi> getValues(String meth)async{
    Responce res = Responce();
  
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return RulesApi.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory RulesApi.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
    var list = json.decode(resp) as List;
      List<RulesByPidm> dataList =
          list.map((data) => RulesByPidm.fromJson(data)).toList();
if(dataList.isEmpty){
return  RulesApi(
        book:null,
        stcode: code,
        errorMsg: 'No Book to show now'
    );
}else{
 return  RulesApi(
        book:dataList,
        stcode: code,
        errorMsg: null
    );
}
  
      }
      else{
      return  RulesApi(
        book:null,
        stcode: code,
        errorMsg: resp
    );
      }
}}


class RulesByPidm {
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
    dynamic bOokCMdCount;
    int bookLikecount;
    String createdByName;
    QuillController controller = QuillController.basic();
    int viewedByMember;

    RulesByPidm({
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
        required this.bOokCMdCount,
        required this.bookLikecount,
        required this.createdByName,
        required this.viewedByMember
        //required this.controller
    });

    factory RulesByPidm.fromJson(Map<String, dynamic> json) => RulesByPidm(
        id: json["id"],
        periodId: json["period_Id"]??0,
        title: json["title"],
        description: json["description"],
        bookTypeId: json["rulesType_Id"],
        createBy: json["createBy"],
        createdOn: json["createdOn"],
        updateBy: json["updateBy"],
        updateOn: json["updateOn"],
        tags: json["tags"],
        bOokCMdCount: json["bOokCMdCount"]??0,
        bookLikecount: json["rulesLikecount"]??0,
        createdByName: json["createdByName"]??'',
        viewedByMember:json["viewedByMember"]
        // controller:  QuillController(
        // //  document: Document.fromJson(jsonDecode(json["description"])),
        //   selection: TextSelection.collapsed(offset: 0)) 
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "period_Id": periodId,
        "title": title,
        "description": description,
        "rulesTypeId": bookTypeId,
        "createBy": createBy,
        "createdOn": createdOn.toString(),
        "updateBy": updateBy,
        "updateOn": updateOn.toString(),
        "tags": tags,
       // "bOokCMdCount": bOokCMdCount,
        //"bookLikecount": bookLikecount,
       // "createdByName": createdByName,
    };

    static Future<RulesByPidm?> getBooks(String meth)async{
    Responce res = Responce();
    res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,res.responceBody!);
    if(res.resCode! >= 200 && res.resCode! <= 210 ){
      Map<String, dynamic> jsons = json.decode(res.responceBody!);
      return RulesByPidm.fromJson(jsons);

    }else{
      return null;
    }
  }
}
