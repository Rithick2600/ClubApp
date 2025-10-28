// To parse this JSON data, do
//
//     final getAllMembers = getAllMembersFromJson(jsonString);


import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServiceGet.dart';
import '../ResPonceModel.dart';

class GetRandomCode{
    String? randomCode;
    String? errorMsg;
    int? stcode;
GetRandomCode({
  required this.randomCode,
  required this.errorMsg,
  required this.stcode
});

       static Future<GetRandomCode> getValues(String meth)async{
    Responce res = Responce();
  //  res = await GetJWTTokenS.callApi();
    res = await ServiceGet.callApi(meth,UserDetails.token);
    return GetRandomCode.fromjsons(res.resCode!,res.responceBody!,);
  }

   factory GetRandomCode.fromjsons(int code, String resp) {
      if(code >= 200 && code <= 210){
  return GetRandomCode(
    randomCode: resp, 
    errorMsg: null, 
    stcode: code);
      }
      else{
      return  GetRandomCode(
    randomCode: null, 
    errorMsg: resp, 
    stcode: code);
      }
}}

