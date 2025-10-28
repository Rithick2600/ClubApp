// To parse this JSON data, do
//
//     final getStatusofPayment = getStatusofPaymentFromJson(jsonString);

class GetStatusofPayment {
    String? response;
    String? merchantId;
    String? subMerchantId;
    String? terminalId;
    dynamic originalBankRrn;
    String? merchantTranId;
    String? amount;
    String? success;
    String? message;
    String? status;
    String? resmsg;
    int? rescode;



    GetStatusofPayment({
        required this.response,
        required this.merchantId,
        required this.subMerchantId,
        required this.terminalId,
       // required this.originalBankRrn,
        required this.merchantTranId,
        required this.amount,
        required this.success,
        required this.message,
        required this.status,
        required this.rescode,
        required this.resmsg
    });

    factory GetStatusofPayment.fromJson(Map<String, dynamic> json, int rescode,String resMsg) {
      if(rescode>=200 && rescode<=210){
        return GetStatusofPayment(
        response: json["response"]??'',
        merchantId: json["merchantId"]??'',
        subMerchantId: json["subMerchantId"]??'',
        terminalId: json["terminalId"]??'',
       // originalBankRrn: json["originalBankRRN"],
        merchantTranId: json["merchantTranId"]??'',
        amount: json["amount"]??'',
        success: json["success"]??'',
        message: json["message"]??'',
        status: json["status"]??'',
        resmsg:resMsg,
        rescode: rescode
    );
      }
      else {
        return GetStatusofPayment(
        response:null,
        merchantId: null,
        subMerchantId: null,
        terminalId: null,
       // originalBankRrn: json["originalBankRRN"],
        merchantTranId:null,
        amount: null,
        success: null,
        message: null,
        status: null,
        resmsg:resMsg ,
        rescode: rescode,

    );
      }
    } 

    Map<String, dynamic> toJson() => {
        "response": response,
        "merchantId": merchantId,
        "subMerchantId": subMerchantId,
        "terminalId": terminalId,
        "originalBankRRN": originalBankRrn,
        "merchantTranId": merchantTranId,
        "amount": amount,
        "success": success,
        "message": message,
        "status": status,
    };
}
