// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, avoid_print
import 'dart:convert';
import 'dart:developer';
import 'package:clubapp/Models/PaymentModel/GetPaymentUrl/GetStatusOFPay.dart';
import 'package:http/http.dart' as http;
import '../Constant/Default.dart';

class GetStOfPayApi {
  static Future<GetStatusofPayment> callApi (String merchantTransID) async{
       try {
      final response = await http.post(Uri.parse(Default.url+ "WebHooks/TransactionStatus?merchantTranId=$merchantTransID"),
          headers: {
            "content-type": "application/json",
          },);

      log("Body message: "+ response.body); 
      log("Status: "+ response.statusCode.toString()); 

    
      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        return GetStatusofPayment.fromJson( json.decode(response.body),response.statusCode,response.body);
      } else {
        print("Error: ${response.body}");
        // throw Exception("Error");
        return GetStatusofPayment.fromJson({},response.statusCode,response.body );
      }
    } catch (e) {
      print("Exception: " + e.toString());
      //  throw Exception(e.toString());
      return GetStatusofPayment.fromJson( {},500,e.toString());
    }
  }
  
}

