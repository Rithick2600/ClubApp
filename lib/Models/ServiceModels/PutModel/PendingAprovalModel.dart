import 'dart:convert';

import 'package:clubapp/Constant/UserDetails.dart';

import '../../../Service/GetJWTToken.dart';
import '../../../Service/ServicePut.dart';
import '../PostModels/NewRegPost.dart';
import '../ResPonceModel.dart';

class PutMembers {
    MembersMaster membersMaster;
    PutMembers({
        required this.membersMaster,
    });

    static Future<MembersMaster> getValues(String meth)async{
    Responce res = new Responce();
    // res = await GetJWTTokenS.callApi();
  
    res = await ServicePut.callApi(meth,UserDetails.token);
     Map<String, dynamic> jsons ={};
    if(res.resCode! >= 200 && res.resCode! <=210){
     jsons = jsonDecode(res.responceBody!);
    }
   return MembersMaster.fromJson(jsons,res);
  }

}