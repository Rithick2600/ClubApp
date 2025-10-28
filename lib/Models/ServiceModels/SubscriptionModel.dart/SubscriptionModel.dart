// To parse this JSON data, do
//
//     final subscriptionPost = subscriptionPostFromJson(jsonString);


import 'package:clubapp/Service/ServiceListPut.dart';
import '../ResPonceModel.dart';

class SubscriptionPost {
    int ?id;
    int ?periodId;
    String ?name;
    int ?isFixedAmount;
    double ?amount;
    // int ?bankId;
    // String? subscriptionFrom;
    // String? subscriptionTo;
    // int ?intervalType;
    // int ?interval;
    int ? stcode;
    String? msg; 

    SubscriptionPost({
        required this.id,
        required this.periodId,
        required this.name,
        required this.isFixedAmount,
        required this.amount,
        // required this.bankId,
        // required this.subscriptionFrom,
        // required this.subscriptionTo,
        // required this.intervalType,
        // required this.interval,
         this.msg,
         this.stcode
    });

    factory SubscriptionPost.fromJson2(Responce res) {
      if(res.resCode!>= 200 && res.resCode!<= 210 ){
          return SubscriptionPost(
        id: null,
        periodId: null,
        name: null,
        isFixedAmount: null,
        amount:null,
        // bankId: null,
        // subscriptionFrom: null,
        // subscriptionTo: null,
        // intervalType: null,
        // interval: null,
        msg: res.responceBody,
        stcode: res.resCode
    );
      }
      else{
        return SubscriptionPost(
        id: null,
        periodId: null,
        name: null,
        isFixedAmount: null,
        amount:null,
        // bankId: null,
        // subscriptionFrom: null,
        // subscriptionTo: null,
        // intervalType: null,
        // interval: null,
        msg: res.responceBody,
        stcode: res.resCode
    );
      }
      
    }

    factory SubscriptionPost.fromJson(Map<String, dynamic> json,Responce res) {
      if(res.resCode!>= 200 && res.resCode!<= 210 ){
        return SubscriptionPost(
        id: json["id"],
        periodId: json["periodId"],
        name: json["name"],
        isFixedAmount: json["isFixedAmount"],
        amount: json["amount"],
        // bankId: json["bankId"],
        // subscriptionFrom: json["subscriptionFrom"],
        // subscriptionTo: json["subscriptionTo"],
        // intervalType: json["intervalType"],
        // interval: json["interval"],
        msg: null,
        stcode: res.resCode
    );
      }
      else{
        return SubscriptionPost(
        id: null,
        periodId: null,
        name: null,
        isFixedAmount: null,
        amount:null,
        // bankId: null,
        // subscriptionFrom: null,
        // subscriptionTo: null,
        // intervalType: null,
        // interval: null,
        msg: res.responceBody,
        stcode: res.resCode
    );
      }
      
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "name": name,
        "isFixedAmount": isFixedAmount,
        "amount": amount,
        // "bankId": bankId,
        // "subscriptionFrom": subscriptionFrom.toString(),
        // "subscriptionTo": subscriptionTo.toString(),
        // "intervalType": intervalType,
        // "interval": interval,
    };

         static Future<SubscriptionPost> putValues(String meth,String token,List<SubscriptionPost> postmembers)async{
    Responce res = new Responce();
      var body =  postmembers.map((e) => e.toJson()).toList();
   
    res = await ServicePutBodyList.callApi(meth,token ,body);
   return SubscriptionPost.fromJson2(res);
  }
}
