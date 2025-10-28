// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print, unused_local_variable
import 'dart:convert';
import 'dart:developer';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';
import '../Constant/Helper.dart';

class GetJWTTokenS {
  static Future<Responce> callApi () async{
    Responce res = new Responce();
     String? mobileNo = await HelperFunctions.getMobile();
     String? fcm = await HelperFunctions.getFCM();
      String? deviceID = await HelperFunctions.getDeviceID();
       try {
        log(Default.url+ 'Authenticate/AuthorizationwithMobileNo');
      final response = await http.post(Uri.parse(Default.url+ 'Authenticate/AuthorizationwithMobileNo'),
          headers: {
            "content-type": "application/json",
          },
          body: jsonEncode({
           "deviceCode": "$deviceID",
           "mobileNo": "$mobileNo",
           "fcmCode": "$fcm"
                 }));
      log("req json: "+  jsonEncode({
           "deviceCode": "$deviceID",
           "mobileNo": "$mobileNo",
           "fcmCode": "$fcm"
                 }));           
      log("Body message: "+ response.body); 
      log("Body message: "+ response.statusCode.toString()); 
    
      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        res.resCode = response.statusCode ;
        res.responceBody = response.body;
        return res;
      }
      else if(response.statusCode >= 400 && response.statusCode <= 410){
         res.resCode = response.statusCode ;
        res.responceBody = response.body;
        return res;
      } else {
         res.resCode = response.statusCode ;
        res.responceBody = "Exceptions";
        print("Error: ${response.body}");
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

