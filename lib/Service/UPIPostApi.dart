// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print
import 'dart:convert';
import 'dart:developer';
import 'package:clubapp/Models/PaymentModel/GetPaymentUrl/GetPaymentUrlModel.dart';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';

class UPIPOST {
  static Future<GetUpiURl> callApi (Map<String,dynamic> body) async{
       try {
      final response = await http.post(Uri.parse(Default.url+ "WebHooks/EazyPayTransaction"),
          headers: {
            "content-type": "application/json",
          },
          body: jsonEncode(body));

      log("Body message: "+ response.body); 
      log("Status: "+ response.statusCode.toString()); 

    
      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        return GetUpiURl.fromJson( json.decode(response.body),response.statusCode,response.body);
      } else {
        print("Error: ${response.body}");
        // throw Exception("Error");
        return GetUpiURl.fromJson({},response.statusCode,response.body );
      }
    } catch (e) {
      print("Exception: " + e.toString());
      //  throw Exception(e.toString());
      return GetUpiURl.fromJson( {},500,e.toString());
    }
  }
  
}

