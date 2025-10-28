// To parse this JSON data, do
//
//     final getDesignations = getDesignationsFromJson(jsonString);


import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';

class PostDesignationsApi {
    int id;
    String designation;
    int fullrights;
    PostDesignationsApi({
        required this.id,
        required this.designation,
        required this.fullrights
    });

    factory PostDesignationsApi.fromJson(Map<String, dynamic> json) => PostDesignationsApi(
        id: json["id"],
        designation: json["designation"],
        fullrights: json['fullRights']
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "designation": designation,
        "meetings":0,
        "fullRights": fullrights
    };


  static Future<Responce> getValues(String meth,PostDesignationsApi databook)async{
    Responce res = new Responce();
  //  res = await GetJWTTokenS.callApi();
      var body =  databook.toJson();
    res = await ServicePost.callApi(meth,UserDetails.token ,body);
   return res;
  }
}
