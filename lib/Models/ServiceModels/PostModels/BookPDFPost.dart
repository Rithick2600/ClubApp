// To parse this JSON data, do
//
//     final bookPost = bookPostFromJson(jsonString);

import 'package:clubapp/Controllers/Common/CommonModels/MediaDataApi.dart';
import '../ResPonceModel.dart';


class BookPDFPost {
    BooksMediaDtos booksMediaDtos;
    BookPDFPost({
        required this.booksMediaDtos,
        
    });

  //   static Future<BooksMediaDtos> getValues(String meth,String token,BooksMediaDtos postmembers)async{
  //   Responce res = new Responce();
  //     var body =  postmembers.toJson();
   
  //   res = await ServicePost.callApi(meth,token ,body);
  //    Map<String, dynamic> jsons ={};
  //   if(res.resCode! >= 200 && res.resCode! <=210){
  //    jsons = jsonDecode(res.responceBody!);
  //   }
  //  return BooksMediaDtos.fromJson(jsons,res);
  // }
}

class BooksMediaDtos extends MediaDataApi{
    int? id;
    // int? booksId;
    // int? mediaType;
    // String? mediaUrl;
    // bool? isActive;
 String ?formFiles;
    String? bookname;
    // int? rescode;
    // String? resmeg;

    BooksMediaDtos({
        required this.id,
        required super.mediaType,
         required super.MediaID,
        required super.mediaUrl,
        required super.isactive,
        required super.resmsg,
        required super.stCode,
         this.formFiles,
         this.bookname,
    });

    factory BooksMediaDtos.fromJson(Map<String, dynamic> json,Responce res){
      if(res.resCode! >= 200 && res.resCode! <=210){
        return BooksMediaDtos(
        id: json["id"],
        MediaID: json["booksId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isactive: json["isActive"],
        stCode: res.resCode,
        resmsg: res.responceBody
    );
      }else{
       return BooksMediaDtos(
        id: null,
        MediaID: null,
        mediaType: null,
        mediaUrl: null,
        isactive: null,
        stCode: res.resCode,
        resmsg: res.responceBody
    );
      }
    } 

    // Map<String, dynamic> toJson() => {
    //     "id": id,
    //     "booksId": booksId,
    //     "mediaType":mediaType,
    //     "mediaUrl": mediaUrl,
    //     "isActive": isActive,
    //     // "formFiles": formFiles,
    //     // "bookname": bookname,
    // };
}
