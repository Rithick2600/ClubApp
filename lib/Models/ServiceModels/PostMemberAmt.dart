// To parse this JSON data, do
//
//     final foodTypePost = foodTypePostFromJson(jsonString);

import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import '../../../Service/ServicePost.dart';

class PostMemnberAmont {
  int membersId;
  int isPaid;
  String referanceNo;

  PostMemnberAmont({
    required this.membersId,
    required this.isPaid,
    required this.referanceNo,
  });

  factory PostMemnberAmont.fromJson(Map<String, dynamic> json) => PostMemnberAmont(
        membersId: json["membersId"],
        isPaid: json["isPaid"],
        referanceNo: json["referanceNo"],
      );

  Map<String, dynamic> toJson() =>
      {"membersId": membersId, "referanceNo": referanceNo, "isPaid": isPaid};

  static Future<Responce> getValues(
      String meth, String token, PostMemnberAmont postmembers) async {
    Responce res = new Responce();
    var body = postmembers.toJson();
    res = await ServicePost.callApi(meth, token, body);

    return res;
  }
}
