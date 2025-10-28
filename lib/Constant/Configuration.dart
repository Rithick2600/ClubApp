// ignore_for_file: unnecessary_string_interpolations, prefer_const_constructors, prefer_const_literals_to_create_immutables, prefer_interpolation_to_compose_strings, unused_local_variable, prefer_const_declarations,
// import 'package:dart_ipify/dart_ipify.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:io';
import 'package:clubapp/Constant/Default.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:uuid/uuid.dart';
import 'package:html/dom.dart';

//  import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:jaguar_jwt/jaguar_jwt.dart';
// import 'package:jwt_io/jwt_io.dart';

class Config {
  showSnackBars(String title, String msg, Color color) {
    Get.showSnackbar(GetSnackBar(
      title: title,
      message: msg,
      duration: Duration(seconds: 2),
    ));
  }

  showDropDownBard(String title, String msg, Color color, Widget widget) {
    Get.defaultDialog(title: title, content: widget);
  }

  disableKeyBoard(BuildContext context) {
    FocusScopeNode focus = FocusScope.of(context);
    if (!focus.hasPrimaryFocus) {
      focus.unfocus();
    }
  }

  String getUniqueID() {
    var uuid = Uuid();

    return uuid.v1().toString().replaceAll("-", "");
  }

  static bool validateYear(DateTime date) {
    bool res = false;
    print('select date' + date.toString());
    print('from date' + Default.fromdate.toString());
    print('to date' + Default.todate.toString());

    DateTime fromdate =
        new DateFormat("yyyy-MM-dd hh:mm:ss").parse(Default.fromdate);
    DateTime todate =
        new DateFormat("yyyy-MM-dd hh:mm:ss").parse(Default.todate);

    //  List<String> data = Default.years.toString().split("-");
    //  print('default year1::'+data[0]);
    //  String year  = "20";
    //  year = year + data[0];
    //  print('default year::2::'+data[0]);
    //  print('default year::3::'+year);
    //  print('default year::4::'+date.year.toString());

    //  if(year == date.year.toString()){
    //   res = true;
    //  }
    if (date.isAfter(fromdate) && date.isBefore(todate)) {
      return true;
    }

    return res;
  }

  String currentDateTime() {
    DateTime now = DateTime.now();

    String currentDateTime =
        "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  String currentDateTimeWithTS() {
    DateTime now = DateTime.now();

    String currentDateTime =
        "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}T${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  String currentDateOnly() {
    DateTime now = DateTime.now();

    String currentDateTime =
        "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}T${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  String updateDateTime(String date) {
    DateTime now = DateTime.now();
    List<String> slpitDate = date.split("-");
    date = '';
    for (int i = slpitDate.length - 1; i >= 0; i--) {
      if (i == 0) {
        date = date + slpitDate[i];
      } else {
        date = date + slpitDate[i] + "-";
      }
    }
    var formtdate = DateTime.parse(date);
    String currentDateTime =
        "${formtdate.year.toString()}-${formtdate.month.toString().padLeft(2, '0')}-${formtdate.day.toString().padLeft(2, '0')}T${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  String updateDateOnly(String date) {
    DateTime now = DateTime.now();
    List<String> slpitDate = date.split("-");
    date = '';
    for (int i = slpitDate.length - 1; i >= 0; i--) {
      if (i == 0) {
        date = date + slpitDate[i];
      } else {
        date = date + slpitDate[i] + "-";
      }
    }
    var formtdate = DateTime.parse(date);
    String currentDateTime =
        "${formtdate.year.toString()}-${formtdate.month.toString().padLeft(2, '0')}-${formtdate.day.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  //
  String alignDateT(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    String dateT = date.replaceAll("T", "");
    var dates = DateTime.parse(date);
    print(
        "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}");
    return "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}";
  }

  String splitTime(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    String dateT = date.replaceAll("T", " ");
    var dates = DateTime.parse(dateT);
    String formattedTime = DateFormat('kk:mm:a').format(dates);
    return formattedTime;
  }

  String splitTime24HrTo12(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    var dates = DateTime.parse(date);
    return DateFormat("h:mm a").format(dates).toString();
  }

  String alignDate(String date) {
    var dates = DateTime.parse(date);
    print(
        "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}");
    return "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}";
  }

  String getTimeOnly(String date) {
    if (date.contains('00:00:00')) {
      return '';
    } else {
      if (!date.contains(':') || !date.contains('T')) {
        return '';
      }
      String dateT = date.replaceAll("T", "");
      var dates = DateTime.parse(date);
      DateFormat formatter = DateFormat('hh:mm a');
      String formated = formatter.format(dates);
      return formated.substring(
        0,
      );
    }

    //dates = DateTime.parse(formated);
    //"${dates.hour}:${dates.minute}:${dates.second.toString().padLeft(2, '0')} ${dates.}";
  }

  String getDateOnly(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    String dateT = date.replaceAll("T", "");
    var dates = DateTime.parse(date);
    DateFormat formatter = DateFormat('dd-MM-yyyy');
    String formated = formatter.format(dates);
    return formated;
    //dates = DateTime.parse(formated);
    //"${dates.hour}:${dates.minute}:${dates.second.toString().padLeft(2, '0')} ${dates.}";
  }

  String serverFomDate(String date) {
    var dates = DateTime.parse(date);
    print(
        "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}");
    return "${dates.year}-${dates.month.toString().padLeft(2, '0')}-${dates.day.toString().padLeft(2, '0')}";
  }

  String combaineDate(String date, String time) {
    List<String> slpitDate = date.split("-");
    date = '';
    for (int i = slpitDate.length - 1; i >= 0; i--) {
      if (i == 0) {
        date = date + slpitDate[i];
      } else {
        date = date + slpitDate[i] + "-";
      }
    }
    String dateStr = date; //"2022-08-01";
    String oldTimeStr = time; //"03:10 pm";
    DateTime? newDateTime;
    String temp = oldTimeStr.toString().padLeft(8, '0');
    String newDate = (dateStr + "T" + temp.substring(0, 5) + ":00.000"); //
//  newDate.trim();
//  newDate = temp + ":00.000";
    DateFormat formatter = DateFormat('yyyy-MM-ddThh:mm:ss');
    DateTime nt = DateTime.parse(newDate);
    print(formatter.format(nt));
    return (formatter.format(nt));
  }

  String combaineDate2(String date, String time) {
    print('test');
    List<String> slpitDate = date.split("-");
    date = '';
    for (int i = slpitDate.length - 1; i >= 0; i--) {
      if (i == 0) {
        date = date + slpitDate[i];
      } else {
        date = date + slpitDate[i] + "-";
      }
    }
    String dateStr = date;
    String oldTimeStr = time;
    DateTime? newDateTime;
    print('test2: ' + time.toString());
    print('testdate: ' + dateStr.toString());

    String newDate = (dateStr + "T" + time.substring(0, 5) + ":00.00"); //
    print('test4: ' + newDate.toString());

    // DateTime nt = DateTime.parse(newDate);
    // print(nt);
    return newDate.toString();
  }

  static String getMonth(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    var dates = DateTime.parse(date);
    print("Month: ${dates.month.toString().padLeft(1, '0')}");
    return ("${dates.month.toString().padLeft(1, '0')}");
  }

  static String getMonthName(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    var dates = DateTime.parse(date);
    //  final DateFormat format1 = DateFormat('MMM');//! abbreviated, exp. : Jan, Feb, Mar
    final DateFormat format2 = DateFormat('MMMM');
    print(format2.format(dates));
    return (format2.format(dates));
  }

  static String getDOB(String date) {
    if (!date.contains(':') || !date.contains('T')) {
      return '';
    }
    var dates = DateTime.parse(date);
    //  final DateFormat format1 = DateFormat('MMM');//! abbreviated, exp. : Jan, Feb, Mar
    final DateFormat format2 = DateFormat('MMM');
    print(format2.format(dates));
    return ("${dates.day}/" + format2.format(dates));
  }

  String serverFomDateTime(String date, String time) {
    var dates = DateTime.parse(date);
    print(
        "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}");
    return "${dates.year}-${dates.month.toString().padLeft(2, '0')}-${dates.day.toString().padLeft(2, '0')}T${timeFormat24(time)}";
  }

  String timeFormat24(String time) {
    //DateTime date= DateFormat.jm().parse("6:45 PM");
    DateTime date2 = DateFormat("hh:mm a")
        .parse("$time"); // think this will work better for you
// format date
// print(DateFormat("HH:mm").format(date));
    print(DateFormat("HH:mm").format(date2));

    return date2.toString();
  }

  String onlytimeFormat24(String time) {
    print(time);

    //DateTime date= DateFormat.jm().parse("6:45 PM");
    DateTime date2 = DateFormat("hh:mm a")
        .parse("$time"); // think this will work better for you
// format date
// print(DateFormat("HH:mm").format(date));
    print("tes::" + DateFormat("HH:mm").format(date2));

    return DateFormat("HH:mm").format(date2).toString();
  }

  String onlytimeFormat24new(String time) {
    //DateTime date= DateFormat.jm().parse("6:45 PM");
    DateTime date2 = DateFormat("hh:mm:ss a")
        .parse("$time"); // think this will work better for you
// format date
// print(DateFormat("HH:mm").format(date));
    print(DateFormat("HH:mm").format(date2));

    return DateFormat("HH:mm").format(date2).toString();
  }

  String capitalize(String str) {
    if (str.isEmpty) return str;
    return str.substring(0, 1).toUpperCase() + str.substring(1);
  }

//   String timeformat(){
//    TimeOfDay? selectedTime = TimeOfDay.fromDateTime(DateTime.parse("12:56 PM"));

// var replacingTime = selectedTime.replacing(
//                             hour: selectedTime.hour,
//                             minute: selectedTime.minute);

// String formattedTime = replacingTime.hour.toString().padLeft(2, '0') +
//                                 ":" +
//                                 replacingTime.minute.toString().padLeft(2, '0');
//                 log("time "+formattedTime);
//   return formattedTime;

//   }

  Future<String?> getStoreVersion(String myAppBundleId) async {
    String? storeVersion;
    if (Platform.isAndroid) {
      PlayStoreSearchAPI playStoreSearchAPI = PlayStoreSearchAPI();
      Document? result2 =
          await playStoreSearchAPI.lookupById(myAppBundleId, country: 'IN');
      if (result2 != null) storeVersion = playStoreSearchAPI.version(result2);
      // log('PlayStore version: $storeVersion}');
      // } else if (Platform.isIOS) {

      // log('AppStore version: $storeVersion}');
    } else if (Platform.isIOS) {
      ITunesSearchAPI iTunesSearchAPI = ITunesSearchAPI();
      Map<dynamic, dynamic>? result =
          await iTunesSearchAPI.lookupByBundleId(myAppBundleId, country: 'IN');
      if (result != null) storeVersion = iTunesSearchAPI.version(result);
    } else {
      storeVersion = null;
    }
    return storeVersion;
  }

  Future<String> showVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    // log("packageInfo.version::" + packageInfo.version.toString());
    //  ConstantValues.appversion = packageInfo.version;
    // log("packageInfo.versionConstant::" + ConstantValues.appversion.toString());

    return packageInfo.version;
  }
  static String k_m_b_generator(String numbers) {
    int num = int.parse(numbers);
    if (num > 999 && num < 99999) {
      return "${(num / 1000).toStringAsFixed(1)} K";
    } else if (num > 99999 && num < 999999) {
      return "${(num / 1000).toStringAsFixed(0)} K";
    } else if (num > 999999 && num < 999999999) {
      return "${(num / 1000000).toStringAsFixed(1)} M";
    } else if (num > 999999999) {
      return "${(num / 1000000000).toStringAsFixed(1)} B";
    } else {
      return num.toString();
    }
  }

  // open urls

  Future<void> launchInWebViewadrees(Uri url) async {
    if (!await launchUrl(
      url, //
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: const WebViewConfiguration(
          headers: <String, String>{'my_header_key': 'my_header_value'}),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  Future<bool> launchPayment(Uri url) async {
    if (await launchUrl(url, //
        mode: LaunchMode.externalApplication)) {
      return true;
    } else {
      return false;
    }
  }

  void launchEmailSubmission() async {
    final Uri params = Uri(
        scheme: 'mailto',
        path: 'admin@gmail.com',
        queryParameters: {
          'subject': 'Default Subject',
          'body': 'Default body'
        });

    if (await canLaunchUrl(params)) {
      await launchUrl(params);
    } else {
      print('Could not launch $params');
    }
  }

  static Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

// jwt decode

  String decodeJson(String tokenString) {
    final token = tokenString;
    final encodedPayload = token.split('.')[1];
    List<String> encoded = token.split('.');
    print("11:: " + utf8.fuse(base64).decode(base64.normalize(encoded[0])));
    print("2:: " + utf8.fuse(base64).decode(base64.normalize(encoded[1])));
    // print("2:: "+utf8.fuse(base64).decode(base64.normalize(encoded[2])));
    print("3:: " + encoded[2]);

    final payloadData =
        utf8.fuse(base64).decode(base64.normalize(encodedPayload));
    print(payloadData);
    return payloadData;
  }

  Map<String, dynamic> parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('invalid token');
    }

    final payload = _decodeBase64(parts[1]);
    final payloadMap = json.decode(payload);
    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('invalid payload');
    }

    print("payloadMap: " + payloadMap.toString());

    print(payloadMap.keys.toString());

    return payloadMap;
  }

  String _decodeBase64(String str) {
    String output = str.replaceAll('-', '+').replaceAll('_', '/');

    switch (output.length % 4) {
      case 0:
        break;
      case 2:
        output += '==';
        break;
      case 3:
        output += '=';
        break;
      default:
        throw Exception('Illegal base64url string!"');
    }

    return utf8.decode(base64Url.decode(output));
  }

  Future<String?> getdeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; // unique ID on Android
    }
    return null;
  }

  // for mb
  Future<String> getFileSize(String filepath, int decimals) async {
    var file = File(filepath);
    int bytes = await file.length();
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];
    var i = (math.log(bytes) / math.log(1024)).floor();
    return ((bytes / math.pow(1024, i)).toStringAsFixed(decimals)) +
        ' ' +
        suffixes[i];
  }

  bool isValidPanCardNo(String panCardNo) {
    String regex = "[A-Z]{5}[0-9]{4}[A-Z]{1}";

    final alphanumeric = RegExp(regex);

    if (panCardNo == 'null') {
      return false;
    }

    print("datatta: " + alphanumeric.hasMatch('$panCardNo').toString());
    return alphanumeric.hasMatch('$panCardNo');
  }
}

class NumberFormatter {
  static String formatter(String currentBalance) {
    try {
      // suffix = {' ', 'k', 'M', 'B', 'T', 'P', 'E'};
      double value = double.parse(currentBalance);
      if (value >= 1000 && value < 10000) {
        // less than a million
        return value.toStringAsFixed(0) + 'K';
      }
      if (value >= 10000 && value < 100000) {
        // less than a million
        return value.toStringAsFixed(1) + 'K';
      } else if (value >= 100000 && value < 1000000) {
        // less than a million
        return value.toStringAsFixed(0) + 'K';
      } else if (value >= 1000000 && value < (1000000 * 10 * 100)) {
        // less than 100 million
        double result = value / 1000000;
        return result.toStringAsFixed(0) + "M";
      } else if (value >= (1000000 * 10 * 100) &&
          value < (1000000 * 10 * 100 * 100)) {
        // less than 100 billion
        double result = value / (1000000 * 10 * 100);
        return result.toStringAsFixed(0) + "B";
      } else if (value >= (1000000 * 10 * 100 * 100) &&
          value < (1000000 * 10 * 100 * 100 * 100)) {
        // less than 100 trillion
        double result = value / (1000000 * 10 * 100 * 100);
        return result.toStringAsFixed(0) + "T";
      }
    } catch (e) {
      print(e);

      return e.toString();
    }

    return currentBalance;
  }

  disableKeyBoard(BuildContext context) {
    FocusScopeNode focus = FocusScope.of(context);
    if (!focus.hasPrimaryFocus) {
      focus.unfocus();
    }
  }


  // ! **** UNIQUE ID ****
}

// deocder''

// claims(){
//    try {
//     String token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1laWQiOiJSQUpBIiwiaHR0cDovL3d3dy53My5vcmcvMjAwMS9YTUxTY2hlbWEjaW50ZWdlcjMyIjoiMiIsImh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hI3N0cmluZyI6InN0cmluZyIsIm5iZiI6MTY4ODQ3ODU1NiwiZXhwIjoxNjg4NDc5NzU2LCJpYXQiOjE2ODg0Nzg1NTZ9.7Zwa_r8sUk0P4nFucvOYWsDgKgeKCDgPlUvk5zAr3sg';

//  final key = 'thisIsMysecuritykey';
// final claimSet = JwtClaim(
//     // subject: 'kleak',
//     // issuer: 'teja',
//     // audience: <String>['audience1.example.com', 'audience2.example.com'],
//     // otherClaims: <String,dynamic>{
//     //   'typ': 'authnresponse',
//     //   'pld': {'k': 'v'}},
//    // maxAge: const Duration(minutes: 5)
//     );

// String token2 = issueJwtHS256(claimSet, key);
// print(token2);

// final JwtClaim decClaimSet = verifyJwtHS256Signature(token,'',
//defaultIatExp: false
// );
// print(decClaimSet);

// JwtClaim claimSet =  decClaimSet.validate();
// log("jsoncliam: :"+decClaimSet.toString());

//  print('JWT ID: "${decClaimSet.jwtId}"');

//    print('subject: "${decClaimSet.subject}"');
// if (claimSet.jwtId != null) {
//    print(claimSet.jwtId);
// }
// if (claimSet.containsKey('typ')) {
//   final v = claimSet['typ'];
//   if (v is String) {
//      print(v);
//   } else {
//     //...
//   }
// }

//...
//   } catch (e){//on JwtException
//   print("excep "+e.toString());
//   }
// }
//

//  String sharedSecret = 's3cr3t';

//String senderCreatesJwt() {
// Create a claim set
// final claimSet = JwtClaim(
//   issuer: 'teja',
//   subject: 'kleak',
//   audience: <String>['client1.example.com', 'client2.example.com'],
//   jwtId: _randomString(32),
//   otherClaims: <String, dynamic>{
//     'typ': 'authnresponse',
//     'pld': {'k': 'v'}
//   },
//   maxAge: const Duration(minutes: 5),
// );

// // Generate a JWT from the claim set
// final token = issueJwtHS256(claimSet, sharedSecret);

// print('JWT: "$token"\n');

// return token;
// }

// void receiverProcessesJwt(String token) {
//try {
// Verify the signature in the JWT and extract its claim set

// List<String> encoded = token.split('.');
//final decClaimSet = verifyJwtHS256Signature(token, encoded[2]);
// print('JwtClaim: $decClaimSet\n');

// Validate the claim set

// decClaimSet.validate(issuer: 'teja', audience: 'client2.example.com');

// Use values from claim set

//   if (decClaimSet.jwtId != null) {
//     print('JWT ID: "${decClaimSet.jwtId}"');
//   }
//   if (decClaimSet.subject != null) {
//     print('Subject: "${decClaimSet.subject}"');
//   }
//   if (decClaimSet.issuedAt != null) {
//     print('Issued At: ${decClaimSet.issuedAt}');
//   }
//   if (decClaimSet.containsKey('typ')) {
//     final dynamic v = decClaimSet['typ'];
//     if (v is String) {
//       print('typ: "$v"');
//     } else {
//       print('Error: unexpected type for "typ" claim');
//     }
//   }
// } on JwtException catch (e) {
//   print('Error: bad JWT: $e');
// }
// }

// String _randomString(int length) {
//   const chars =
//       '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
//   final rnd = Random(DateTime.now().millisecondsSinceEpoch);
//   final buf = StringBuffer();

//   for (var x = 0; x < length; x++) {
//     buf.write(chars[rnd.nextInt(chars.length)]);
//   }
//   return buf.toString();
// }

// decoderJson() {
//   String token =
//       "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1laWQiOiJSQUpBIiwiaHR0cDovL3d3dy53My5vcmcvMjAwMS9YTUxTY2hlbWEjaW50ZWdlcjMyIjoiMiIsImh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hI3N0cmluZyI6InN0cmluZyIsIm5iZiI6MTY4ODUzNTA1MSwiZXhwIjoxNjg4NTM2MjUxLCJpYXQiOjE2ODg1MzUwNTF9.LzeiPARx8B-5mwxMXasR4LviXTw6GVO97wZu1MXOMXI";

// Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
// print("jwttt: "+decodedToken.toString());

// print("1: "+ decodedToken['http://www.w3.org/2001/XMLSchema#integer32']);
//  print("1: "+ decodedToken['nameid']);
//   print("1: "+ decodedToken['http://www.w3.org/2001/XMLSchema#string']);
//    print("1: "+ decodedToken['nbf'].toString());
//      print("1: "+ decodedToken['nbf'].toString());
//      print("1: "+ decodedToken['exp'].toString());
//       print("1: "+ decodedToken['iat'].toString());

//   String a =  decodedToken['http://www.w3.org/2001/XMLSchema#integer32'];

//      print("1: "+ a.toString());

//    Map<String, dynamic>? decodedToken2  =  JwtDecoder.tryDecode(token);

//  print("jwttt2222: "+decodedToken2.toString());
//   bool isTokenExpired = JwtDecoder.isExpired(token);

//   if (!isTokenExpired) {
//   }

//   DateTime expirationDate = JwtDecoder.getExpirationDate(token);

//   print(expirationDate);

//   Duration tokenTime = JwtDecoder.getTokenTime(token);

//   print(tokenTime.inDays);
// }

// void mainssss(){
//  String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1laWQiOiJSQUpBIiwiaHR0cDovL3d3dy53My5vcmcvMjAwMS9YTUxTY2hlbWEjaW50ZWdlcjMyIjoiMiIsImh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hI3N0cmluZyI6InN0cmluZyIsIm5iZiI6MTY4ODUzMzk5NywiZXhwIjoxNjg4NTM1MTk3LCJpYXQiOjE2ODg1MzM5OTd9.wsrkyi0Q5d9H96PH24vJZP7FpMOe-XUHoUHhSwBdAmg";

//   // Split the token into three parts: header, payload, and signature
//   List<String> tokenParts = token.split('.');

//   // Extract the payload from the token
//   List<int> payload = base64Url.decode(tokenParts[1]);

//   // Decode the payload JSON
//   Map<String, dynamic> claims = jsonDecode(utf8.decode(payload));

//   // Access the individual claim values
//   String nameId = claims['nameid'];
//   var integer32Values = (claims['http://www.w3.org/2001/XMLSchema#integer32'] as List<dynamic>).cast<String>();
//   String stringValue = claims['http://www.w3.org/2001/XMLSchema#string'];
//   int nbf = claims['nbf'];
//   int exp = claims['exp'];
//   int iat = claims['iat'];

//   // Print the claim values
//   print('nameid: $nameId');
//   print('integer32 values: $integer32Values');
//   print('string value: $stringValue');
//   print('nbf: $nbf');
//   print('exp: $exp');
//   print('iat: $iat');
// }

// void mainssss() {
//   const token =
//       "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1laWQiOiJSQUpBIiwiaHR0cDovL3d3dy53My5vcmcvMjAwMS9YTUxTY2hlbWEjaW50ZWdlcjMyIjoiMiIsImh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hI3N0cmluZyI6InN0cmluZyIsIm5iZiI6MTY4ODUzNzEzNSwiZXhwIjoxNjg4NTM4MzM1LCJpYXQiOjE2ODg1MzcxMzV9.NdHCcmzU-to8bEk6TdeSdCCukXO0_cR3uvI83_OA8p8";

//   final decodedToken = JwtToken.payload(token);
//   print(decodedToken.toString());
//   final isTokenExpired = JwtToken.isExpired(token);

//   if (!isTokenExpired) {
//   }

//   final expirationDate = JwtToken.getExpirationDate(token);

//   print(expirationDate);

//   final tokenTime = JwtToken.getTokenTime(token);

//   print(tokenTime.inDays);
// }

// get device id

//  Future<String> getDeviceID()async{
//   String? deviceId = await PlatformDeviceId.getDeviceId;

//  return  deviceId!;
// }

//  static final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
//   Map<String, dynamic> _deviceData = <String, dynamic>{};

//   Future<void> initPlatformState() async {

//     var deviceData = <String, dynamic>{};

//     try {
//       if (kIsWeb) {
//         //deviceData = _readWebBrowserInfo(await deviceInfoPlugin.webBrowserInfo);
//       } else {
//         deviceData = switch (defaultTargetPlatform) {
//           TargetPlatform.android =>
//             readAndroidBuildData(await deviceInfoPlugin.androidInfo),
//           TargetPlatform.iOS =>
//             readIosDeviceInfo(await deviceInfoPlugin.iosInfo),
//           TargetPlatform.linux =>
//             _readLinuxDeviceInfo(await deviceInfoPlugin.linuxInfo),
//           TargetPlatform.windows =>
//             _readWindowsDeviceInfo(await deviceInfoPlugin.windowsInfo),
//           TargetPlatform.macOS =>
//             _readMacOsDeviceInfo(await deviceInfoPlugin.macOsInfo),
//           TargetPlatform.fuchsia => <String, dynamic>{
//               'Error:': 'Fuchsia platform isn\'t supported'
//             },
//         };
//       }
//     } on PlatformException {
//       deviceData = <String, dynamic>{
//         'Error:': 'Failed to get platform version.'
//       };
//     }
//   }

//     Map<String, dynamic> _readLinuxDeviceInfo(LinuxDeviceInfo data) {
//     return <String, dynamic>{
//       'name': data.name,
//       'version': data.version,
//       'id': data.id,
//       'idLike': data.idLike,
//       'versionCodename': data.versionCodename,
//       'versionId': data.versionId,
//       'prettyName': data.prettyName,
//       'buildId': data.buildId,
//       'variant': data.variant,
//       'variantId': data.variantId,
//       'machineId': data.machineId,
//     };
//   }

//   Map<String, dynamic> _readWebBrowserInfo(WebBrowserInfo data) {
//     return <String, dynamic>{
//       'browserName': describeEnum(data.browserName),
//       'appCodeName': data.appCodeName,
//       'appName': data.appName,
//       'appVersion': data.appVersion,
//       'deviceMemory': data.deviceMemory,
//       'language': data.language,
//       'languages': data.languages,
//       'platform': data.platform,
//       'product': data.product,
//       'productSub': data.productSub,
//       'userAgent': data.userAgent,
//       'vendor': data.vendor,
//       'vendorSub': data.vendorSub,
//       'hardwareConcurrency': data.hardwareConcurrency,
//       'maxTouchPoints': data.maxTouchPoints,
//     };
//   }

//   Map<String, dynamic> _readMacOsDeviceInfo(MacOsDeviceInfo data) {
//     return <String, dynamic>{
//       'computerName': data.computerName,
//       'hostName': data.hostName,
//       'arch': data.arch,
//       'model': data.model,
//       'kernelVersion': data.kernelVersion,
//       'majorVersion': data.majorVersion,
//       'minorVersion': data.minorVersion,
//       'patchVersion': data.patchVersion,
//       'osRelease': data.osRelease,
//       'activeCPUs': data.activeCPUs,
//       'memorySize': data.memorySize,
//       'cpuFrequency': data.cpuFrequency,
//       'systemGUID': data.systemGUID,
//     };
//   }

//   Map<String, dynamic> _readWindowsDeviceInfo(WindowsDeviceInfo data) {
//     return <String, dynamic>{
//       'numberOfCores': data.numberOfCores,
//       'computerName': data.computerName,
//       'systemMemoryInMegabytes': data.systemMemoryInMegabytes,
//       'userName': data.userName,
//       'majorVersion': data.majorVersion,
//       'minorVersion': data.minorVersion,
//       'buildNumber': data.buildNumber,
//       'platformId': data.platformId,
//       'csdVersion': data.csdVersion,
//       'servicePackMajor': data.servicePackMajor,
//       'servicePackMinor': data.servicePackMinor,
//       'suitMask': data.suitMask,
//       'productType': data.productType,
//       'reserved': data.reserved,
//       'buildLab': data.buildLab,
//       'buildLabEx': data.buildLabEx,
//       'digitalProductId': data.digitalProductId,
//       'displayVersion': data.displayVersion,
//       'editionId': data.editionId,
//       'installDate': data.installDate,
//       'productId': data.productId,
//       'productName': data.productName,
//       'registeredOwner': data.registeredOwner,
//       'releaseId': data.releaseId,
//       'deviceId': data.deviceId,
//     };
//   }

//    Map<String, dynamic> readAndroidBuildData(AndroidDeviceInfo build) {
//     return <String, dynamic>{
//       'version.securityPatch': build.version.securityPatch,
//       'version.sdkInt': build.version.sdkInt,
//       'version.release': build.version.release,
//       'version.previewSdkInt': build.version.previewSdkInt,
//       'version.incremental': build.version.incremental,
//       'version.codename': build.version.codename,
//       'version.baseOS': build.version.baseOS,
//       'board': build.board,
//       'bootloader': build.bootloader,
//       'brand': build.brand,
//       'device': build.device,
//       'display': build.display,
//       'fingerprint': build.fingerprint,
//       'hardware': build.hardware,
//       'host': build.host,
//       'id': build.id,
//       'manufacturer': build.manufacturer,
//       'model': build.model,
//       'product': build.product,
//       'supported32BitAbis': build.supported32BitAbis,
//       'supported64BitAbis': build.supported64BitAbis,
//       'supportedAbis': build.supportedAbis,
//       'tags': build.tags,
//       'type': build.type,
//       'isPhysicalDevice': build.isPhysicalDevice,
//       'systemFeatures': build.systemFeatures,
//       'displaySizeInches':
//           ((build.displayMetrics.sizeInches * 10).roundToDouble() / 10),
//       'displayWidthPixels': build.displayMetrics.widthPx,
//       'displayWidthInches': build.displayMetrics.widthInches,
//       'displayHeightPixels': build.displayMetrics.heightPx,
//       'displayHeightInches': build.displayMetrics.heightInches,
//       'displayXDpi': build.displayMetrics.xDpi,
//       'displayYDpi': build.displayMetrics.yDpi,
//       'serialNumber': build.serialNumber,
//     };
//   }

//   Map<String, dynamic> readIosDeviceInfo(IosDeviceInfo data) {
//     return <String, dynamic>{
//       'name': data.name,
//       'systemName': data.systemName,
//       'systemVersion': data.systemVersion,
//       'model': data.model,
//       'localizedModel': data.localizedModel,
//       'identifierForVendor': data.identifierForVendor,
//       'isPhysicalDevice': data.isPhysicalDevice,
//       'utsname.sysname:': data.utsname.sysname,
//       'utsname.nodename:': data.utsname.nodename,
//       'utsname.release:': data.utsname.release,
//       'utsname.version:': data.utsname.version,
//       'utsname.machine:': data.utsname.machine,
//     };
//   }

// String slpitCurrency(String value) {
//   int values = int.parse(value);
//   var format = NumberFormat.currency(
//     name: "INR", locale: 'en_IN',
//     decimalDigits: 0, // change it to get decimal places
//     symbol: '₹ ',
//   );
//   String formattedCurrency = format.format(values);
//   return formattedCurrency;
// }

//   String slpitCurrency2(String value) {
//   int values = int.parse(value);
//   var format = NumberFormat.currency(
//     name: "INR", locale: 'en_IN',
//     decimalDigits: 0, // change it to get decimal places
//     symbol: '',
//   );
//   String formattedCurrency = format.format(values);
//   return formattedCurrency;
// }
