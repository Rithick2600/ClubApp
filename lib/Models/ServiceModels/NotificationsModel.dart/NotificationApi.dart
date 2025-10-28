// ignore_for_file: unused_local_variable

import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'Notifications.dart';
import 'NotificationsResp.dart';

class SendNotifiactions {
  static Future<NotificationResModel> getGlobalData(
      NotifyModel notify, int bookID, String navi) async {
    int resCode = 0;
    Map data = {
        "to": "/topics/${notify.to}",
        "notification": {
          "title": "${notify.title}",
          "body": "${notify.msg}",
          "sound": "default",
        },
        "data": {"id": "${bookID}", "navigation": "${navi}"}
      };
    log(data.toString());
    try {
      var body = {
        "to": "/topics/${notify.to}",
        "notification": {
          "title": "${notify.title}",
          "body": "${notify.msg}",
          "sound": "default",
        },
        "data": {"id": "${bookID}", "navigation": "${navi}"}
      };
      final response =
          await http.post(Uri.parse("https://fcm.googleapis.com/fcm/send"),
              headers: {
                "content-type": "application/json",
                "Authorization":
                "key=AAAATaz5oZw:APA91bE5memh4unzNXmc0qZUo0Q6m3KZLLrwEay1l4L0X7u_GF5u8zHrQY3UZwhQSjPYRgVu-qp2tobQSblOexjTVGlVwCIztRvF4AqRvk29FytDbgTNDNp5g7-MVQUesaMu2B_G1BUA"
                   // "key=AAAATnfIaC0:APA91bGsMHY-I4o47YeNFfJSOZMD8YUGtwjGr2JJuWQW1KoQ7pgNkmyWAoaoVJ5HN2ie_1u8IQI9zmJvekdqLso6nxhaDAj8_sEtLg-GOgltQAn5E9ZuPu6Fn7AuEf6Y_pPNuvXnz49a"
              },
              body: jsonEncode(body));
      log("Body req: " + jsonEncode(body));
      log("Body message body: " + response.body.toString());
      log("Status code : " + response.statusCode.toString());

      resCode = response.statusCode;

      if (response.statusCode == 200) {
        // Map data = json.decode(response.body);
        return NotificationResModel.fromJsonSubs(response.body, resCode);
      } else {
        // throw Exception("Error");
        return NotificationResModel.fromJsonSubs(response.body, resCode);
      }
    } catch (e) {
      //  throw Exception(e.toString());
      return NotificationResModel.fromJsonSubs(e.toString(), resCode);
    }
  }
}
