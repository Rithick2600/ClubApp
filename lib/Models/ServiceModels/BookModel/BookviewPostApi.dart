// To parse this JSON data, do
//
//     final bookViewPost = bookViewPostFromJson(jsonString);

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class BookViewPost {
  int? id;
  int? bookId;
  int? memberId;
  String? likedOn;
  int? stCode;
  String? msg;
  BookViewPost(
      {required this.id,
      required this.bookId,
      required this.memberId,
      required this.likedOn,
      this.msg,
      this.stCode});

  static Future<Responce> getValues(String meth, BookViewPost databook) async {
    Responce res = new Responce();
    //  res = await GetJWTTokenS.callApi();
    var body = databook.toJson();
    // log("body: "+body.toString());
    res = await ServicePost.callApi(meth, UserDetails.token, body);
    //  Map<String, dynamic> jsons ={};
    // if(res.resCode! >= 200 && res.resCode! <=210){
    // // jsons = jsonDecode(res.responceBody!);
    // }
    return res;
  }

  factory BookViewPost.fromJson(Map<String, dynamic> json, Responce res) {
    if (res.resCode! >= 200 && res.resCode! <= 210) {
      return BookViewPost(
          id: json["id"],
          bookId: json["bookId"],
          memberId: json["memberId"],
          likedOn: json["likedOn"],
          stCode: res.resCode,
          msg: null);
    } else {
      return BookViewPost(
          id: json["id"],
          bookId: json["bookId"],
          memberId: json["memberId"],
          likedOn: json["likedOn"],
          stCode: res.resCode,
          msg: res.responceBody);
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "bookId": bookId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
      };
}
