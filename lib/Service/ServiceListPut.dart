// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';
import '../Models/ServiceModels/ResPonceModel.dart';

class ServicePutBodyList {
  static Future<Responce> callApi (String url,String token,List<Map<String,dynamic>> body) async{
    int  resCode = 0;
    log("url "+url);
       log("Body req Put: "+ jsonEncode(body));
       try {
      final response = await http.put(Uri.parse(Default.url+ url),
          headers: {
            "content-type": "application/json",
            "Authorization":"Bearer $token"
          },
           body: jsonEncode(body));
      log("Body message: "+ response.body); 
      log("Body message: "+ response.statusCode.toString()); 

      resCode = response.statusCode;
    
      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        return Responce.getRes( resCode,response.body);
      } else {
        print("Error: ${response.body}");
        // throw Exception("Error");
        return Responce.getRes(resCode,'Error');
      }
    } catch (e) {
      print("Exception: " + e.toString());
      //  throw Exception(e.toString());
      return Responce.getRes( resCode,e.toString());
    }
  }
  
}

