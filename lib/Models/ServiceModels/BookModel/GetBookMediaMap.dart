// To parse this JSON data, do
//
//     final bookMediaByPidm = bookMediaByPidmFromJson(jsonString);
import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class CallBookMediaApi{

List<BookMediaByPidm> ?bookMedia;
    String? errorMsg;
    int? stcode;
CallBookMediaApi({
  required this.bookMedia,
  required this.errorMsg,
  required this.stcode
});

    static Future<CallBookMediaApi> getValues(String meth)async{
    Responce res = Responce();
    // res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
      return CallBookMediaApi.fromjsons(res);
  }

   factory CallBookMediaApi.fromjsons(Responce  resp) {
      if(resp.resCode! >= 200 && resp.resCode! <= 210){
    var list = json.decode(resp.responceBody!) as List;
      List<BookMediaByPidm> dataList =
          list.map((data) => BookMediaByPidm.fromJson(data)).toList();
          if(dataList.isEmpty){
              return  CallBookMediaApi(
        bookMedia:null,
        stcode: resp.resCode,
        errorMsg: resp.responceBody
    );
          }else{
   return  CallBookMediaApi(
        bookMedia:dataList,
        stcode: resp.resCode,
        errorMsg: null
    );}
      }
      else{
      return  CallBookMediaApi(
        bookMedia:null,
        stcode: resp.resCode,
        errorMsg: resp.responceBody
    );
      }
}}
class BookMediaByPidm extends MediaFiles{
    int id;
    int booksId;
    bool isActive;

    BookMediaByPidm({
        required this.id,
        required this.booksId,
        required super.mediaType,
        required super.mediaUrl,
        required this.isActive,
    });

    factory BookMediaByPidm.fromJson(Map<String, dynamic> json) => BookMediaByPidm(
        id: json["id"],
        booksId: json["booksId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "booksId": booksId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
    };
}
