// To parse this jsons data, do
//
//     final BookServ = BookServFromjsons(jsonsString);

import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/ServiceGet.dart';
import 'package:flutter_quill/flutter_quill.dart';
import '../../../Service/GetJWTToken.dart';
import '../ResPonceModel.dart';

class BOOKApi {
  List<BookByPidm>? book;
  String? errorMsg;
  int? stcode;
  BOOKApi({required this.book, required this.errorMsg, required this.stcode});

  static Future<BOOKApi> getValues(String meth) async {
    Responce res = Responce();

    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    return BOOKApi.fromjsons(
      res.resCode!,
      res.responceBody!,
    );
  }

  factory BOOKApi.fromjsons(int code, String resp) {
    if (code >= 200 && code <= 210) {
      var list = json.decode(resp) as List;
      List<BookByPidm> dataList =
          list.map((data) => BookByPidm.fromJson(data)).toList();
      if (dataList.isEmpty) {
        return BOOKApi(
            book: null, stcode: code, errorMsg: 'No Book to show now');
      } else {
        return BOOKApi(book: dataList, stcode: code, errorMsg: null);
      }
    } else {
      return BOOKApi(book: null, stcode: code, errorMsg: resp);
    }
  }
}

class BookByPidm {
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

  BookByPidm(
      {required this.id,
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

  factory BookByPidm.fromJson(Map<String, dynamic> json) => BookByPidm(
      id: json["id"],
      periodId: json["period_Id"] ?? 0,
      title: json["title"],
      description: json["description"],
      bookTypeId: json["bookType_Id"],
      createBy: json["createBy"],
      createdOn: json["createdOn"],
      updateBy: json["updateBy"],
      updateOn: json["updateOn"],
      tags: json["tags"],
      bOokCMdCount: json["bOokCMdCount"] ?? 0,
      bookLikecount: json["bookLikecount"] ?? 0,
      createdByName: json["createdByName"],
      viewedByMember: json["viewedByMember"]
      // controller:  QuillController(
      // //  document: Document.fromJson(jsonDecode(json["description"])),
      //   selection: TextSelection.collapsed(offset: 0))
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "period_Id": periodId,
        "title": title,
        "description": description,
        "bookType_Id": bookTypeId,
        "createBy": createBy,
        "createdOn": createdOn.toString(),
        "updateBy": updateBy,
        "updateOn": updateOn.toString(),
        "tags": tags,
        "bOokCMdCount": bOokCMdCount,
        "bookLikecount": bookLikecount,
        "createdByName": createdByName,
      };

  static Future<BookByPidm?> getBooks(String meth) async {
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth, UserDetails.token);
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      Map<String, dynamic> jsons = json.decode(res.responceBody!);
      return BookByPidm.fromJson(jsons);
    } else {
      return null;
    }
  }
}
