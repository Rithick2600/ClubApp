// To parse this JSON data, do
//
//     final bookMediaModel = bookMediaModelFromJson(jsonString);
import 'dart:convert';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';


// List<BookMediaModel> bookMediaModelFromJson(String str) => List<BookMediaModel>.from(json.decode(str).map((x) => BookMediaModel.fromJson(x,)));

String bookMediaModelToJson(List<BookMediaModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class CallBookMedia{

List<BookMediaModel> ?book;
    String? errorMsg;
    int? stcode;
CallBookMedia({
  required this.book,
  required this.errorMsg,
  required this.stcode
});

    static Future<CallBookMedia> getValues(String meth)async{
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return CallBookMedia.fromjsons(res);
  }

   factory CallBookMedia.fromjsons(Responce  resp) {
      if(resp.resCode! >= 200 && resp.resCode! <= 210){
    var list = json.decode(resp.responceBody!) as List;
      List<BookMediaModel> dataList =
          list.map((data) => BookMediaModel.fromJson(data,resp)).toList();

   return  CallBookMedia(
        book:dataList,
        stcode: resp.resCode,
        errorMsg: null
    );
      }
      else{
      return  CallBookMedia(
        book:null,
        stcode: resp.resCode,
        errorMsg: resp.responceBody
    );
      }
}}


class BookMediaModel  {
    int ?id;
    int ?booksId;
    int ?mediaType;
    String ?mediaUrl;
    bool ?isActive;
    dynamic books;

    String? errorMsg;
    int? stcode;

    BookMediaModel({
        required this.id,
        required this.booksId,
        required this.mediaType,
        required this.mediaUrl,
        required this.isActive,
        required this.books,
        required this.errorMsg,
        required this.stcode
    });

    factory BookMediaModel.fromJson(Map<String, dynamic> json, Responce res) {
      if(res.resCode! >= 200 && res.resCode! <= 210){
        return BookMediaModel(
        id: json["id"],
        booksId: json["booksId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
        books: json["books"],
        errorMsg: null,
        stcode: res.resCode
    );
      }
      else{
return BookMediaModel(
        id: json["id"],
        booksId: json["booksId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
        books: json["books"],
        errorMsg: null,
        stcode: res.resCode
    );
      }
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "booksId": booksId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
        "books": books,
    };
}
