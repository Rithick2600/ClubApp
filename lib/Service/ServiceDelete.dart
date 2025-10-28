// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';
import '../Models/ServiceModels/ResPonceModel.dart';

class ServiceDelete {
  static Future<Responce> callApi (String url,String token) async{
    int  resCode = 0;
    log("url "+url);
       try {
      final response = await http.delete(Uri.parse(Default.url+ url),
          headers: {
            "content-type": "application/json",
            "Authorization":"Bearer $token"
          },);
      log("Body message: "+ response.statusCode.toString()); 

      resCode = response.statusCode;
    
      if (response.statusCode == 200 || response.statusCode == 204) {
        return Responce.getRes( resCode,response.body);
      } else {
        print("Error: ${response.body}");
        return Responce.getRes(resCode,'Error', );
      }
    } catch (e) {
      resCode = 500;
      print("Exception: " + e.toString());
      //  throw Exception(e.toString());
      return Responce.getRes( resCode,e.toString(),);
    }
  }
  
}

