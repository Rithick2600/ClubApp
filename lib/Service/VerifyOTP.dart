// To parse this JSON data, do
//     final welcome = welcomeFromJson(jsonString);
// import 'dart:convert';

// ignore_for_file: unnecessary_new, unnecessary_string_interpolations, unnecessary_brace_in_string_interps

import 'dart:convert';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';
import '../Models/ServiceModels/ResPonceModel.dart';


class VerifyOTP{
    String? nameid;
    String? httpWwwW3Org2001XmlSchemaInteger32;
    String? httpWwwW3Org2001XmlSchemaString;
    int? nbf;
    int? exp;
    int? iat;
    String? jsonToken;
    String? errorMsg;
    int? stcode;
    

    static Future<VerifyOTP> getValues(String mobile,String otp)async{
    Responce res = new Responce();

    res = await VerifyOTP.callApi(mobile,otp);

   return VerifyOTP.fromJson(res.resCode!,res.responceBody!,);
  }

    VerifyOTP({
        required this.nameid,
        required this.httpWwwW3Org2001XmlSchemaInteger32,
        required this.httpWwwW3Org2001XmlSchemaString,
        required this.nbf,
        required this.exp,
        required this.iat,
        required this.errorMsg,
        required this.stcode,
        required this.jsonToken
    });

    factory VerifyOTP.fromJson(int code, String rsp){
      Config config = new Config();
      if(code >= 200 && code <= 210){
       //String decoded =  config.decodeJson(rsp);
       HelperFunctions.saveJWTToken(rsp);
        Map<String, dynamic> jres  =config.parseJwt(rsp);
        //  json.decode(decoded);
        return VerifyOTP(
        nameid: jres["nameid"],
        httpWwwW3Org2001XmlSchemaInteger32: jres["http://www.w3.org/2001/XMLSchema#integer32"],
        httpWwwW3Org2001XmlSchemaString: jres["http://www.w3.org/2001/XMLSchema#string"],
        nbf: jres["nbf"],
        exp: jres["exp"],
        iat: jres["iat"],
        stcode: code,
        errorMsg: null,
        jsonToken: rsp
    );}
      else {
        return VerifyOTP(
        nameid: null,
        httpWwwW3Org2001XmlSchemaInteger32:null,
        httpWwwW3Org2001XmlSchemaString: null,
        nbf:null,
        exp: null,
        iat:null,
        stcode: code,
        errorMsg: rsp,
        jsonToken: null
    );}} 

    Map<String, dynamic> toJson() => {
        "nameid": nameid,
        "http://www.w3.org/2001/XMLSchema#integer32": httpWwwW3Org2001XmlSchemaInteger32,
        "http://www.w3.org/2001/XMLSchema#string": httpWwwW3Org2001XmlSchemaString,
        "nbf": nbf,
        "exp": exp,
        "iat": iat,
    };

      static Future<Responce> callApi (String mobile,String otp) async{
    Responce res = new Responce();
       try {
        print('verify otp url::'+Default.url+ 'Authenticate/ValidateOtp?mobileNo=$mobile&OTP=$otp');
      final response = await http.post(Uri.parse(Default.url+ 'Authenticate/ValidateOtp?mobileNo=$mobile&OTP=$otp'),
          headers: {
            "content-type": "application/json",
          },         
      );
      print('api rescode::'+response.statusCode.toString());
      if (response.statusCode == 200) {
        res.resCode = response.statusCode ;
        res.responceBody = response.body;
        return res;
      } else {
         res.resCode = response.statusCode ;
        res.responceBody = "Exceptions";
     //   print("Error: ${json.decode(response.body)}");
        // throw Exception("Error");
        return res;
      }
    } catch (e) {
       res.resCode =500;
       res.responceBody = "Exception: " + e.toString();
      print("Exception: " + e.toString());
      //  throw Exception(e.toString());
      return res;
    }
  }
}
