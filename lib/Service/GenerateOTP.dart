// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print, unused_local_variable, unnecessary_string_interpolations
import 'dart:convert';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';

class GenerateOTP {
  static Future<Responce> callApi (String mobile) async{
    Responce res = new Responce();
       try {
      final response = await http.post(Uri.parse(Default.url+ 'Authenticate/GenerateOTPWithMobile'),
          headers: {
            "content-type": "application/json",
          },
          body: jsonEncode
          ("$mobile"));
      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        res.resCode = response.statusCode ;
        res.responceBody = response.body;
       
        return res;
      } else {
         res.resCode = response.statusCode ;
        res.responceBody = response.body;
        //print("Error: ${json.decode(response.body)}");
        // throw Exception("Error");
        return res;
      }
    } catch (e) {
       res.resCode =500;
       res.responceBody = "Exception: " + e.toString();
      //  throw Exception(e.toString());
      return res;
    }
  }
}

