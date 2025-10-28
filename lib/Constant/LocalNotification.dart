// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  AndroidNotificationChannel channel = AndroidNotificationChannel(
      "hig_importance_channel", "High Importance Notification",
      importance: Importance.high, playSound: true, showBadge: true);

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  void showNitification(
      {String? titile, String? msg, RemoteMessage? message}) async {
    if (message!.notification!.android!= null) {
      if(message.notification!.android!.imageUrl!=null){
         //  String? url = _getImageUrl(message.notification!);
     // String? filePath = await _downloadAndSavePicture(url, 'notify');
      // NotificationDetails notificationDetails =
      //     _buildDetails(titile!, msg!, filePath, true);
      //      await flutterLocalNotificationsPlugin.show(
      //   1,
      //   titile,
      //   msg,
      //   notificationDetails
      //   );
      }
   
    }else{
  await flutterLocalNotificationsPlugin.show(
        1,
        titile ?? 'Testing !!!',
        msg ?? 'Testing how are you',
        NotificationDetails(
            android: AndroidNotificationDetails(
          channel.id, channel.name,
          importance: Importance.high,
          color: Colors.red,
          playSound: true,
          enableVibration: true,
          enableLights: true,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          fullScreenIntent: false,
          // styleInformation: StyleInformation()
        ))
        );
    }  
  }

   void showNitification2(
      {String? titile, String? msg, }) async {

  await flutterLocalNotificationsPlugin.show(
        1,
        titile ?? 'Testing !!!',
        msg ?? 'Testing how are you',
        NotificationDetails(
            iOS:DarwinNotificationDetails() )
        );
    }  
  

  String? _getImageUrl(RemoteNotification notification) {
    if (Platform.isIOS && notification.apple != null) {
      return notification.apple?.imageUrl;
    }
    if (Platform.isAndroid && notification.android != null) {
      return notification.android?.imageUrl;
    }
    return null;
  }

  // Future<String?> _downloadAndSavePicture(String? url, String fileName) async {
  //   if (url == null) return null;
  //   final Directory directory = await getApplicationDocumentsDirectory();
  //   final String filePath = '${directory.path}/$fileName';
  //   final http.Response response = await http.get(Uri.parse(url));
  //   final File file = File(filePath);
  //   await file.writeAsBytes(response.bodyBytes);
  //   return filePath;
  // }

  NotificationDetails _buildDetails(
      String title, String body, String? picturePath, bool showBigPicture) {
    final AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      styleInformation: buildBigPictureStyleInformation(
          title, body, picturePath, showBigPicture),
      importance: Importance.high,
      color: Colors.red,
      playSound: true,
      enableVibration: true,
      enableLights: true,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      fullScreenIntent: false,
    );
    //   final IOSNotificationDetails iOSPlatformChannelSpecifics = IOSNotificationDetails(
    //   attachments: [if (picturePath != null) IOSNotificationAttachment(picturePath)],
    // );
    final NotificationDetails details = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      //iOS: iOSPlatformChannelSpecifics,
    );
    return details;
  }

  BigPictureStyleInformation? buildBigPictureStyleInformation(
    String title,
    String body,
    String? picturePath,
    bool showBigPicture,
  ) {
    if (picturePath == null) return null;
    final FilePathAndroidBitmap filePath = FilePathAndroidBitmap(picturePath);
    return BigPictureStyleInformation(
      showBigPicture ? filePath : const FilePathAndroidBitmap("empty"),
      largeIcon: filePath,
      contentTitle: title,
      htmlFormatContentTitle: true,
      summaryText: body,
      htmlFormatSummaryText: true,
    );
  }


// for ios

// Future<void> setup() async {
// const androidInitializationSetting = AndroidInitializationSettings('@mipmap/ic_launcher');
// const iosInitializationSetting = DarwinInitializationSettings();
// const initSettings = InitializationSettings(android: androidInitializationSetting,
//  iOS: iosInitializationSetting);
// await flutterLocalNotificationsPlugin.initialize(initSettings);
// }

void showLocalNotification(String title, String body) {
const androidNotificationDetail = AndroidNotificationDetails(
'0', // channel Id
'general' // channel Name
);
const iosNotificatonDetail = DarwinNotificationDetails(
  presentSound:true,
  presentAlert:true,
  presentBadge:true,
  presentBanner:true
);


const notificationDetails = NotificationDetails(
  iOS: iosNotificatonDetail,
  android: androidNotificationDetail,
);
flutterLocalNotificationsPlugin.show(0, title, body, notificationDetails);
}


  Future init()async{
  AndroidInitializationSettings android = const AndroidInitializationSettings('ic_launcher');

  var ios = DarwinInitializationSettings(
  requestAlertPermission :true,
   requestSoundPermission : true,
   requestBadgePermission : true,
   onDidReceiveLocalNotification: ( id,  title, body, payload) async{ });

   var initSettings = InitializationSettings(android: android,
   iOS: ios );

 await  flutterLocalNotificationsPlugin.initialize(initSettings,
   onDidReceiveNotificationResponse: (details) {});
}

  notificationss(){
      return NotificationDetails(
         android: AndroidNotificationDetails(
          channel.id, channel.name,
          importance: Importance.high,
          color: Colors.red,
          playSound: true,
          enableVibration: true,
          enableLights: true,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          fullScreenIntent: false,
          // styleInformation: StyleInformation()
        ),
        // AndroidNotificationDetails("channelId", "channelName",importance: Importance.high),
        iOS: DarwinNotificationDetails()
      );
  }
Future Shownoti({int id=0,String? title,String? body, String? payload,  })async{
  flutterLocalNotificationsPlugin.show(id, title, body, await notificationss());
}

 cancelNotifications()async{
  await flutterLocalNotificationsPlugin.cancelAll();
}


}
