// To parse this JSON data, do
//
//     final fundPostView = fundPostViewFromJson(jsonString);
import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class FundPostView {
    int id;
    int projectId;
    int memberId;
    String likedOn;

    FundPostView({
        required this.id,
        required this.projectId,
        required this.memberId,
        required this.likedOn,
    });

    factory FundPostView.fromJson(Map<String, dynamic> json) => FundPostView(
        id: json["id"],
        projectId: json["projectId"],
        memberId: json["memberId"],
        likedOn: json["likedOn"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "projectId": projectId,
        "memberId": memberId,
        "likedOn": likedOn.toString(),
    };

          static Future<Responce> getValues(String meth,
        FundPostView postmembers)async{
        Responce res = new Responce();
        var body =  postmembers.toJson();
        Responce res2 = await GetJWTTokenS.callApi();
        res = await ServicePost.callApi(meth,res2.responceBody! ,body);
   
        return res;
  }
}
