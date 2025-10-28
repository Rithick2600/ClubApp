// To parse this JSON data, do
//
//     final getUpiURl = getUpiURlFromJson(jsonString);


class GetUpiURl {
    Response? response;
    String? qrCode;
    String? responsedecrpted;
    String? responsebody;
    int? stcode;
    String? msg;

    GetUpiURl({
        required this.response,
        required this.qrCode,
        required this.responsedecrpted,
        required this.responsebody,
        this.msg,
        this.stcode
    });

    factory GetUpiURl.fromJson(Map<String, dynamic> json, int stcode, String msg) {
      if(stcode>=200 && stcode <= 210){
        return GetUpiURl(
        response: Response.fromJson(json["response"])??null,
        qrCode: json["qrCode"]??'',
        responsedecrpted: json["responsedecrpted"]??'',
        responsebody: json["responsebody"]??'',
        stcode: stcode,
        msg: msg
    );
      }else {
      return  GetUpiURl(
        response: null,
        qrCode: null,
        responsedecrpted: null,
        responsebody: null,
        stcode: stcode,
        msg: msg
    );
      }
    }

    Map<String, dynamic> toJson() => {
        "response": response!.toJson(),
        "qrCode": qrCode,
        "responsedecrpted": responsedecrpted,
        "responsebody": responsebody,
    };


}

class Response {
    String merchantId;
    String terminalId;
    String success;
    String response;
    String message;
    String refId;
    String merchantTranId;
    dynamic amount;

    Response({
        required this.merchantId,
        required this.terminalId,
        required this.success,
        required this.response,
        required this.message,
        required this.refId,
        required this.merchantTranId,
        required this.amount,
    });

    factory Response.fromJson(Map<String, dynamic> json) => Response(
        merchantId: json["merchantId"]??'',
        terminalId: json["terminalId"]??'',
        success: json["success"]??'',
        response: json["response"]??'',
        message: json["message"]??'',
        refId: json["refId"]??'',
        merchantTranId: json["merchantTranId"]??'',
        amount: json["amount"]??'',
    );

    Map<String, dynamic> toJson() => {
        "merchantId": merchantId,
        "terminalId": terminalId,
        "success": success,
        "response": response,
        "message": message,
        "refId": refId,
        "merchantTranId": merchantTranId,
        "amount": amount,
    };
}
