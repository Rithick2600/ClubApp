
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Service/GetJWTToken.dart';
import 'ResPonceModel.dart';

class GetJWTToken {
    String? nameid;
    String? httpWwwW3Org2001XmlSchemaInteger32;
    String? httpWwwW3Org2001XmlSchemaString;
    int? nbf;
    int? exp;
    int? iat;
    String? DesignationId;
    String? jsonToken;
    String? errorMsg;
    int? stcode; 
    String? meetingType;

    static Future<GetJWTToken> getValues(String meth)async{
    Responce res = new Responce();
    // String? deviceID = await HelperFunctions.getDeviceID();
    // log("deviceID: ${deviceID} ");
    // String? mobileNo = await HelperFunctions.getMobile();
    //  String? fcm = await HelperFunctions.getFCM();
    // log("debvice:  $mobileNo" );
    //   var body =  {
    //        "deviceCode": "$deviceID",
    //        "mobileNo": "$mobileNo",
    //        "fcmCode": "$fcm"
    //              };
    res = await GetJWTTokenS.callApi();
    UserDetails.token=res.responceBody!;
   return GetJWTToken.fromJson(res.resCode!,res.responceBody!,);
  }

    GetJWTToken({
        required this.nameid,
        required this.httpWwwW3Org2001XmlSchemaInteger32,
        required this.httpWwwW3Org2001XmlSchemaString,
        required this.nbf,
        required this.exp,
        required this.iat,
        required this.errorMsg,
        required this.stcode,
        required this.jsonToken,
        required this.DesignationId,
        required this.meetingType
    });

    factory GetJWTToken.fromJson(int code, String rsp){
      Config config = new Config();
      if(code >= 200 && code <= 210){
       //String decoded =  config.decodeJson(rsp);
       HelperFunctions.saveJWTToken(rsp);
        Map<String, dynamic> jres  =config.parseJwt(rsp);
        //  json.decode(decoded);
        return GetJWTToken(
        nameid: jres["nameid"],
        httpWwwW3Org2001XmlSchemaInteger32: jres["http://www.w3.org/2001/XMLSchema#integer32"],
        httpWwwW3Org2001XmlSchemaString: jres["http://www.w3.org/2001/XMLSchema#string"],
        nbf: jres["nbf"],
        exp: jres["exp"],
        iat: jres["iat"],
        stcode: code,
        errorMsg: null,
        jsonToken: rsp,
        DesignationId: jres['DesignationId'],//DesignationId
        meetingType: jres['Meetingtype'].toString(),
    );}
      else {
        return GetJWTToken(
        nameid: null,
        httpWwwW3Org2001XmlSchemaInteger32:null,
        httpWwwW3Org2001XmlSchemaString: null,
        nbf:null,
        exp: null,
        iat:null,
        stcode: code,
        errorMsg: rsp,
        jsonToken: null,
        DesignationId: null,
        meetingType: null,
    );}} 

    Map<String, dynamic> toJson() => {
        "nameid": nameid,
        "http://www.w3.org/2001/XMLSchema#integer32": httpWwwW3Org2001XmlSchemaInteger32,
        "http://www.w3.org/2001/XMLSchema#string": httpWwwW3Org2001XmlSchemaString,
        "nbf": nbf,
        "exp": exp,
        "iat": iat,
    };
}



// class GetAllSQModel {

//   static Future<GetAllSQModel> getValues(String meth)async{
//     Responce res = new Responce();

//     res = await CallGetAPi.getGlobalData(meth);

//    return GetAllSQModel.fromJson(res.body, res.stcode);

//   }
//   GetAllSQModel({
//       required this.value,
//      required this.errorMsg,
//       required this.statusCode,
//       required this.Error,
//       required this.nextLink
//       });

//   String? errorMsg;
//   int ? statusCode;
//   List<ValueData> ? value;
//   String? nextLink;
//   Errors? Error;

//   factory GetAllSQModel.fromJson(String resp, int stcode) {
//     var jsons =   json.decode(resp) as Map<String, dynamic>;
//     if(stcode >= 200 && stcode <= 210){
//       var list = jsons['value']  as List;

//       if(list.isEmpty){
//           return GetAllSQModel(
//         value: null,
//          errorMsg: "No data..!!", 
//         statusCode: stcode,
//         Error:null,
//         nextLink: null
//       );
//       }else{
//           List<ValueData> dataList = list.map((dynamic enquiries) => ValueData.fromJson(enquiries))
//           .toList();
//            return GetAllSQModel(
//         value: dataList,
//          errorMsg: null, 
//         statusCode: stcode,
//         Error:null,
//         nextLink: jsons['odata.nextLink'].toString()
//       );
//       }
     
   
//     }else if(stcode >= 400 && stcode <= 410){
//        return GetAllSQModel(
//         value: null,
//          errorMsg: null, 
//         statusCode: stcode,
//         Error:jsons["error"] ==null?null: Errors.fromJson(jsons["error"]),
//         nextLink: null
//       );
//     }
//     else {
//        return GetAllSQModel(
//         value: null,
//          errorMsg: resp, 
//         statusCode: stcode,
//         Error:null,
//         nextLink: null
//       );
//     }
//   }
// }


///
///

// class CallGetAPi {
//   static Future<Responce> getGlobalData(String methodname) async {
//      Responce data = new Responce();
//     try {
//       log(URL.url+methodname);// "Activities"
//       final response = await http.get(
//         Uri.parse(  URL.url+ methodname),
//         headers: {
//           'content-type': 'application/json',
//           "cookie": 'B1SESSION=' + GetValues.sessionID.toString()
//           },
//  );
     
//       print("customer details: " + response.body.toString());
//       print(response.statusCode);
     
    
//           data.body = response.body;

//           data.stcode = response.statusCode;

//         //return GetAllSQModel.fromJson( response.body,response.statusCode);
//         return data;
//     } catch (e) {
//       data.body = e.toString();

//           data.stcode = 500;
//           return data;
//      // return GetAllSQModel.fromJson(e.toString(),500);
//     }
//   }
// }

// class Responce{
//   String body = '';
//   int stcode = 00;
// }