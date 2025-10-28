// To parse this JSON data, do
//
//     final MeetingsPostLike = MeetingsPostLikeFromJson(jsonString);
import 'package:clubapp/Service/GetJWTToken.dart';

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class MeetingsPostLike {
    int id;
    int meetingId;
    int memberId;
    String likedOn;

    MeetingsPostLike({
        required this.id,
        required this.meetingId,
        required this.memberId,
        required this.likedOn,
    });

      static Future<Responce> getValues(String meth,
        MeetingsPostLike postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.toJson();
  Responce res2 = await GetJWTTokenS.callApi();
    res = await ServicePost.callApi(meth,res2.responceBody! ,body);
   return res;
  }

    factory MeetingsPostLike.fromJson(Map<String, dynamic> json) => MeetingsPostLike(
        id: json["id"],
        meetingId: json["meetingId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
    };
}
