// To parse this JSON data, do
//
//     final RulesViewPost = RulesViewPostFromJson(jsonString);

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class RulesViewPost {
    int? id;
    int? bookId;
    int? memberId;
    String? likedOn;
    int ?stCode;
    String ?msg;
    RulesViewPost({
        required this.id,
        required this.bookId,
        required this.memberId,
        required this.likedOn,
        this.msg,
        this.stCode
    });

        static Future<Responce> getValues(String meth,RulesViewPost databook)async{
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

    factory RulesViewPost.fromJson(Map<String, dynamic> json,Responce res) {
      if(res.resCode! >= 200 && res.resCode! <= 210){
        return RulesViewPost(
        id: json["id"],
        bookId: json["rulesId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
        stCode: res.resCode,
        msg: null
    );
      } else {
     return  RulesViewPost(
        id: json["id"],
        bookId: json["rulesId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
        stCode: res.resCode,
        msg: res.responceBody
    );
      }
    } 

    Map<String, dynamic> toJson() => {
        "id": id,
        "rulesId": bookId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
    };
}
