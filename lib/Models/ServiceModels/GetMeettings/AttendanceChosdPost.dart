// To parse this JSON data, do
//
//     final AttendanceChoosedPostApi = AttendanceChoosedPostApiFromJson(jsonString);

import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class AttendanceChoosedPostApi {
    int id;
    int meetingId;
    int memberId;
    int isActive;
    String updatedOn;

    AttendanceChoosedPostApi({
        required this.id,
        required this.meetingId,
        required this.memberId,
        required this.isActive,
        required this.updatedOn,
    });

    factory AttendanceChoosedPostApi.fromJson(Map<String, dynamic> json) => AttendanceChoosedPostApi(
        id: json["id"],
        meetingId: json["meetingId"],
        memberId: json["memberId"],
        isActive: json["isActive"],
        updatedOn: json["updatedOn"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "meetingId": meetingId,
        "memberId": memberId,
        "isActive": isActive,
        "updatedOn": updatedOn.toString(),
    };

     static Future<Responce> getValues(String meth,String token,
        AttendanceChoosedPostApi postmembers)async{
        Responce res = new Responce();
        var body =  postmembers.toJson();
        res = await ServicePost.callApi(meth,token ,body);
   
        return res;
  }
}
