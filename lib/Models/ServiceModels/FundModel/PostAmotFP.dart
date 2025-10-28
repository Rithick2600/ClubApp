// To parse this JSON data, do
//
//     final fundPostAmt = fundPostAmtFromJson(jsonString);

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePost.dart';
import '../ResPonceModel.dart';

class FundPostAmt {
    int id;
    int periodId;
    int memberId;
    String donationDt;
    int fprojectId;
    int amount;
    String referenceNo;
    String remarks;

    FundPostAmt({
        required this.id,
        required this.periodId,
        required this.memberId,
        required this.donationDt,
        required this.fprojectId,
        required this.amount,
        required this.referenceNo,
        required this.remarks,
    });

    factory FundPostAmt.fromJson(Map<String, dynamic> json) => FundPostAmt(
        id: json["id"],
        periodId: json["periodId"],
        memberId: json["memberId"],
        donationDt:json["donationDt"],
        fprojectId: json["fprojectId"],
        amount: json["amount"],
        referenceNo: json["referenceNo"],
        remarks: json["remarks"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "memberId": memberId,
        "donationDt": donationDt.toString(),
        "fprojectId": fprojectId,
        "amount": amount,
        "referenceNo": referenceNo,
        "remarks": remarks,
    };

        static Future<Responce> getValues(String meth,
        FundPostAmt postmembers)async{
        Responce res = new Responce();
        var body =  postmembers.toJson();
        Responce res2 = await GetJWTTokenS.callApi();
        res = await ServicePost.callApi(meth,res2.responceBody! ,body);
   
        return res;
  }
}
