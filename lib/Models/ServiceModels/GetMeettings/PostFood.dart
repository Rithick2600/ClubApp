// To parse this JSON data, do
//
//     final foodTypePost = foodTypePostFromJson(jsonString);

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class FoodTypePost {
    int id;
    int meetingId;
    String foodPreferance;

    FoodTypePost({
        required this.id,
        required this.meetingId,
        required this.foodPreferance,
    });

    factory FoodTypePost.fromJson(Map<String, dynamic> json) => FoodTypePost(
        id: json["id"],
        meetingId: json["meetingId"],
        foodPreferance: json["foodPreferance"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "foodPreferance": foodPreferance,
    };

     static Future<Responce> getValues(String meth,String token,
        FoodTypePost postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
    res = await ServicePost.callApi(meth,token ,body);
   
   return res;
  }
}
