// To parse this JSON data, do
//
//     final postMeetingType = postMeetingTypeFromJson(jsonString);


import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class PostMeetingType {
    int id;
    String meetingDescription;

    PostMeetingType({
        required this.id,
        required this.meetingDescription,
    });

    factory PostMeetingType.fromJson(Map<String, dynamic> json) => PostMeetingType(
        id: json["id"],
        meetingDescription: json["meetingDescription"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingDescription": meetingDescription,
    };

     static Future<Responce> getValues(String meth,PostMeetingType databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  databook.toJson();
    res = await ServicePost.callApi(meth,UserDetails.token ,body);
   return res;
  }
}
