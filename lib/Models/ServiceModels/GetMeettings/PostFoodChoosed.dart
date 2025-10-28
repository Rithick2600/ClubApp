// To parse this JSON data, do
//
//     final foodTypeChoosedPost = foodTypeChoosedPostFromJson(jsonString);

// ignore_for_file: unnecessary_new

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class FoodTypeChoosedPost {
    int memberid;
    int meetingId;
    String preferance;
    String updatedon;
    int isActive;

    FoodTypeChoosedPost({
        required this.memberid,
        required this.meetingId,
        required this.preferance,
        required this.updatedon,
        required this.isActive
    });

    factory FoodTypeChoosedPost.fromJson(Map<String, dynamic> json) => FoodTypeChoosedPost(
        memberid: json["memberid"],
        meetingId: json["meetingId"],
        preferance: json["preferance"],
        updatedon: json["updatedon"],
        isActive: json["IsActive"]
    );

    Map<String, dynamic> toJson() => {
        "memberid": memberid,
        "meetingId": meetingId,
        "Preference": preferance,
        "updatedon": updatedon.toString(),
        "IsActive":isActive
    };


     static Future<Responce> getValues(String meth,String token,
        FoodTypeChoosedPost postmembers)async{
        Responce res = new Responce();
        var body =  postmembers.toJson();
        res = await ServicePost.callApi(meth,token ,body);
   
   return res;
  }
}
