// To parse this JSON data, do
//
//     final eventViewPost = eventViewPostFromJson(jsonString);

// ignore_for_file: unnecessary_new
import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class EventViewPost {
    int id;
    int eventId;
    int memberId;
    String likedOn;

    EventViewPost({
        required this.id,
        required this.eventId,
        required this.memberId,
        required this.likedOn,
    });

            static Future<Responce> getValues(String meth,EventViewPost databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  databook.toJson();
   // log("body: "+body.toString());
    res = await ServicePost.callApi(meth,UserDetails.token ,body);
    //  Map<String, dynamic> jsons ={};
    // if(res.resCode! >= 200 && res.resCode! <=210){
    // // jsons = jsonDecode(res.responceBody!);
    // }
   return res;
  }

    factory EventViewPost.fromJson(Map<String, dynamic> json) => EventViewPost(
        id: json["id"],
        eventId: json["eventId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "eventId": eventId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
    };
}
