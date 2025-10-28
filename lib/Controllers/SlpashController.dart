// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'dart:developer';
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Default.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/RoutesNames.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Models/ServiceModels/GetJWTTokenModel.dart';
import 'package:clubapp/main.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Models/ServiceModels/PeriodModel.dart';

class Splashcon extends ChangeNotifier {
  PeriodModel? selectedYr;
  PeriodModel? get getselectedYr => selectedYr;
  Config config = Config();

  yrbyChoosed(PeriodModel res) async{
    selectedYr = res;
    Default.fromdate = res.fromDt.toString();
    Default.todate = res.toDt.toString();
    HelperFunctions.savePeriodID(selectedYr!.id);
    UserDetails.periodID=(await HelperFunctions.getPeriodID())!;
    

    notifyListeners();
  }

  checkAlredyLogin() async {
    // clear();
    checkPlatFrom();
    getFcm();
  }

  final firebaseMessaging = FirebaseMessaging.instance;
  getFcm() async {
    String? deviceID = await config.getdeviceId();
    await HelperFunctions.saveDeviceID(deviceID!);
    await subscribeTopic();
    String? tok = await firebaseMessaging.getToken();
    await HelperFunctions.saveFCM(tok!);
    log("FCM: " + tok.toString());

    // } else {
    //   // String? tok = await firebaseMessaging.getAPNSToken();
    //   // await HelperFunctions.saveFCM(tok!);
    //   // log("Apns FCM: " + tok.toString());
    //   String? fccm = await firebaseMessaging.getToken();
    //   log("FCM IOS: " + fccm!);
    // }

    String? mobile = await HelperFunctions.getMobile();
    // getMobileNo().then((value) {
    if (mobile != 'null' || mobile != null) {
      await calltokenApi();
    } else {
      Future.delayed(Duration(seconds: 1), () {
        Get.offAllNamed(RoutesName.login);
      });
    }
    //});
  }

  String checkPlatFrom() {
    if (Platform.isAndroid) {
      // FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      //     FlutterLocalNotificationsPlugin();
      // flutterLocalNotificationsPlugin
      //     .resolvePlatformSpecificImplementation<
      //         AndroidFlutterLocalNotificationsPlugin>()!
      //     .requestPermission();

      FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      return 'android';
    } else if (Platform.isIOS) {
      FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      return 'ios';
    }
    return 'other';
  }

  // call api

  Future calltokenApi() async {
    await GetJWTToken.getValues('Authenticate/AuthorizationwithMobileNo')
        .then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        log("data resp ${value.nameid}");
        await HelperFunctions.saveUserName(value.nameid!);
        await HelperFunctions.saveCreatedBYID(
            int.parse(value.httpWwwW3Org2001XmlSchemaInteger32!));
        await HelperFunctions.saveDesignationId(
            int.parse(value.DesignationId!));
        await HelperFunctions.saveMeetingType(int.parse(value.meetingType!));
        await callPeriodApi(
            int.parse(value.httpWwwW3Org2001XmlSchemaInteger32 ?? '0'));
      } else {
        Future.delayed(Duration(seconds: 1), () {
          Get.offAllNamed(RoutesName.login);
        });
      }
    });
  }

  Future<String> getMobileNo() async {
    String? mobile = await HelperFunctions.getMobile();
    return mobile.toString();
  }

  Future<String> gettoken() async {
    String? token = await HelperFunctions.getJWTToken();
    return token!;
  }

  clear() async {
    HelperFunctions.clearJWTToken();
    HelperFunctions.clearMobile();
  }

  // call period api
  List<PeriodModel> Period = [];
  Future callPeriodApi(int id) async {
    String meth = 'InnerWheel/GetPeriodmasterByMemberId?Id=$id';
    await PeriodModelApi.getValues(meth).then((value) async {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.book != null && value.book!.isNotEmpty) {
          HelperFunctions.savePeriodID(value.book![0].id);
          Period = value.book!;
          selectedYr = Period[0];
          Default.fromdate=Period[0].fromDt.toString();
          Default.todate=Period[0].toDt.toString();

          // Default.years = selectedYr!.yr.toString();
          notifyListeners();
          await FirebaseMessaging.instance.subscribeToTopic("clubapp2");
          int? meetingSubs = await HelperFunctions.getMeetingType();
          if (meetingSubs != null && meetingSubs != "null") {
            HttpOverrides.global = MyHttpOverrides();
            String meet = await getMeetingTypes(meetingSubs);
            if (meet.isNotEmpty) {
              await HelperFunctions.saveMeetingTypeName(meet);
              await FirebaseMessaging.instance.subscribeToTopic(meet);
            }
          }
          Future.delayed(Duration(seconds: 2), () {
            Get.offAllNamed(RoutesName.dashboard);
          });
        } else {
          Get.defaultDialog(
              title: 'Alert', middleText: 'Period Master data empty..!!');
        }
      }
    });
  }

  Future subscribeTopic() async {
    bool? issubs = await HelperFunctions.getisSubscribed();

    bool? issubsMeet = await HelperFunctions.getisSubscribedMeeting();
    if (issubs == null || issubs == false) {
      await FirebaseMessaging.instance.subscribeToTopic("innerwheel");
      HelperFunctions.saveisSubscribed(true);
    }

    if (issubsMeet == null || issubsMeet == false) {
      int? meetingSubs = await HelperFunctions.getMeetingType();
      if (meetingSubs != null && meetingSubs != "null") {
        HttpOverrides.global = MyHttpOverrides();
        String meet = await getMeetingTypes(meetingSubs);
        if (meet.isNotEmpty) {
          await HelperFunctions.saveMeetingTypeName(meet);
          await FirebaseMessaging.instance.subscribeToTopic(meet);
          HelperFunctions.saveisSubscribedMeeting(true);
        }
      }
    }
  }
}


  // Config config = new Config();

    //  config.claims();
// String tokenss = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1laWQiOiJSQUpBIiwiaHR0cDovL3d3dy53My5vcmcvMjAwMS9YTUxTY2hlbWEjaW50ZWdlcjMyIjoiMiIsImh0dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hI3N0cmluZyI6InN0cmluZyIsIm5iZiI6MTY4ODUzMzk5NywiZXhwIjoxNjg4NTM1MTk3LCJpYXQiOjE2ODg1MzM5OTd9.wsrkyi0Q5d9H96PH24vJZP7FpMOe-XUHoUHhSwBdAmg';
   // config.decodeJson('');

  //  String token = config.senderCreatesJwt();
    // config.receiverProcessesJwt(tokenss);

// config.parseJwt(tokenss);
// config.mainssss();