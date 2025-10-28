// ignore_for_file: unnecessary_new, list_remove_unrelated_type

import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Constant/Helper.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/BookController.dart';
import 'package:clubapp/Controllers/EventsController.dart';
import 'package:clubapp/Controllers/RulesController.dart';
import 'package:clubapp/DB/DBHelper/DBHelper.dart';
import 'package:clubapp/DB/DBHelper/DBOperations.dart';
import 'package:clubapp/Models/ServiceModels/DashboardModel/DashboardModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import '../Constant/Default.dart';
import '../DB/DBModel/NoticationModel.dart';
import '../Models/ServiceModels/SubscriptionModel.dart/SubscriptionView.dart';
import '../main.dart';
import 'DesignationController.dart';
import 'FundPCont.dart';
import 'MeetingCont.dart';
import 'ProjectsController.dart';

class DashboardCon extends ChangeNotifier {

  Config config = new Config();
  GetDashboardCount? dash;
  bool subsPageActive = false;
  static bool isUserchecked = false;
  List<NotificationModel> notifications= [];
  List<NotificationModel> filterNotifications= [];

   DesignationController designationController = DesignationController();
  Bookcontroller books = new Bookcontroller();
  init() {
    createDB();
    reset();
    getContactPermission();
  }

  createDB() async {
    await DBHelper.getInstance().then((value) {
    });
  }

  reset() async {
    refreshhScreens();
    await callSubsPage();
    await getData();
    await getNotifications();
    await callDesignationsApi();
    UpdateBatch();
  }

  //final Database db = (await DBHelper.getInstance())!;
  //
  /// subscriotion shown un shown
  Future callSubsPage() async {
    String meth = "InnerWheel/GetSUbStatus";
    await SubscriptionViewGetApi.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.Projectlist != null) {
          subsPageActive = value.Projectlist![0].isActive == 1 ? true : false;
          notifyListeners();
        }
      }
    });
  }

  Future<void> swipeRefreshIndiactor() async {
    reset();
  }

  Future getData() async {
    UserDetails.UserName = (await HelperFunctions.getUserName())!;
    UserDetails.periodID = (await HelperFunctions.getPeriodID())!;
    UserDetails.memberId = (await HelperFunctions.getCreatedBYID())!;
    UserDetails.designationId = (await HelperFunctions.getDesignationId())!;
    await checkUser();
    await callDashApi();
  }

  UpdateBatch()async{
      if(Platform.isIOS){
     DBOperations dbop = new DBOperations();
    Database db = (await DBHelper.getInstance())!;
  int? count = await dbop.getUnSeenNotificationCount(db);
  FlutterAppBadger.updateBadgeCount(count??0);
  }
  }

  Future callDashApi() async {
    String meth =
        'InnerWheel/getUnviewedCounts?MemberId=${UserDetails.memberId}&periodId=${UserDetails.periodID}';
    await GetDashboardCount.getValues(meth).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        dash = value;
        for (int i = 0; i < values2.length; i++) {
          if (values2[i].names == 'COMPLETED PROJECTS') {//Completed
            values2[i].viewcont = value.unlikedprojectcount;
          }
          if (values2[i].names == 'FUND RAISING PROJECTS') {
            values2[i].viewcont = value.unliedFprojectcount;
          }
          if (values2[i].names == 'BOOKS') {
            values2[i].viewcont = value.unlikedbookscount;
          }
          if (values2[i].names == 'UPCOMING EVENTS') {
            values2[i].viewcont = value.unlikedeventscount;
          }
          if (values2[i].names == 'MEETING') {
            values2[i].viewcont = value.unlikedmeetingcount;
          }
          if (values2[i].names == 'RULES') {
            values2[i].viewcont = value.unlikedrulescount;
          }
        }
        notifyListeners();
      }
    });
  }

  List<SecondContainer> values2 = [
    SecondContainer(
        icon: Icons.people_alt,
        names: 'MEMBERS',
        assest: 'assets/Members.jpg',
        color: Color(0xff6FE77B)),

     SecondContainer(
        icon: Icons.format_list_bulleted_rounded,
        assest: 'assets/books.webp',
        names: 'FUND RAISING PROJECTS',
        color: Color(0xffFD9680)),    
    

     SecondContainer(
        icon: Icons.attach_money_sharp,
        assest: 'assets/books.webp',
        names: 'DONATIONS',
        color: Color(0xffFD9680)), 

    SecondContainer(
        icon: Icons.assignment_add,
        assest: 'assets/Projects.png',
        names: 'COMPLETED PROJECTS',
        color: Color(0xffE7B76F)),
    SecondContainer(
        icon: Icons.menu_book_outlined,
        assest: 'assets/books.webp',
        names: 'BOOKS',
        color: Color(0xffFD9680)),

     SecondContainer(
        icon: Icons.report_outlined,
        assest: 'assets/newmember.jpg',
        names: 'RULES',
        color: Color(0xff6FA6E7)),

         SecondContainer(
        icon: Icons.mark_email_unread_outlined,
        assest: 'assets/subscribe.png',
        names: 'MEETING',
        color: Color(0xffEC80FD)),

    SecondContainer(
        icon: Icons.event,
        names: 'UPCOMING EVENTS', //paste_rounded
        assest: 'assets/events.png',
        color: Color(0xff80FDFD)),
    SecondContainer(
        icon: Icons.subscriptions_rounded,
        assest: 'assets/subscribe.png',
        names: 'SUBSCRIPTION',
        color: Color(0xffEC80FD)),

       SecondContainer(
        icon: Icons.add_home_outlined,
        assest: 'assets/books.webp',
        names: 'ADMIN',
        color: Color(0xffFD9680)),

      SecondContainer(// chnage here
        icon: Icons.offline_share, names: 'SOCIAL MEDIA',
         assest: 'assets/events.png',color: Color(0xff80FDFD)),
   

    // SecondContainer(
    // icon: Icons.shopping_cart_checkout_rounded,
    //  assest: 'assets/books.webp', names: 'VOUCHER', color: Color(0xffFD9680)),
    //  SecondContainer(
    //     icon: Icons.transform, names: 'RECEIPT',
    //      assest: 'assets/events.png',color: Color(0xff80FDFD)),

 
        // SecondContainer(
    //     icon: Icons.person_add_alt_sharp,
    //     assest: 'assets/newmember.jpg',
    //     names: 'NEW REGISTRATION',
    //     color: Color(0xff6FA6E7)),

    //  SecondContainer(
    //     icon: Icons.transform, names: 'REPORTS',
    //      assest: 'assets/events.png',color: Color(0xff80FDFD)),
  ];

  Future checkUser() async {
      if (UserDetails.designationId != 2 && UserDetails.designationId != 3 &&
    UserDetails.designationId != 6 && UserDetails.designationId != 4&& UserDetails.designationId != 16
    ) {
      // if (values2[9].names == "ADMIN") {
      //   values2.removeAt(9);
      // }
       for(int i=0;i<values2.length; i++){
        if(values2[i].names == "ADMIN"){
          values2.removeAt(i);
        }
      }
      // if (values2[1].names == "NEW REGISTRATION") {
      //   values2.removeAt(1);
      // }
   
    }
    if (subsPageActive == false) {
      for(int i=0;i<values2.length; i++){
        if(values2[i].names == "SUBSCRIPTION"){
          values2.removeAt(i);
        }
      }
    }
     notifyListeners();
  }

  refreshhScreens(){
    values2 = [
    SecondContainer(
        icon: Icons.people_alt,
        names: 'MEMBERS',
        assest: 'assets/Members.jpg',
        color: Color(0xff6FE77B)),

     SecondContainer(
        icon: Icons.format_list_bulleted_rounded,
        assest: 'assets/books.webp',
        names: 'FUND RAISING PROJECTS',
        color: Color(0xffFD9680)),    
    

     SecondContainer(
        icon: Icons.attach_money_sharp,
        assest: 'assets/books.webp',
        names: 'DONATIONS',
        color: Color(0xffFD9680)), 

    SecondContainer(
        icon: Icons.assignment_add,
        assest: 'assets/Projects.png',
        names: 'COMPLETED PROJECTS',
        color: Color(0xffE7B76F)),
    SecondContainer(
        icon: Icons.menu_book_outlined,
        assest: 'assets/books.webp',
        names: 'BOOKS',
        color: Color(0xffFD9680)),

     SecondContainer(
        icon: Icons.report_outlined,
        assest: 'assets/newmember.jpg',
        names: 'RULES',
        color: Color(0xff6FA6E7)),

         SecondContainer(
        icon: Icons.mark_email_unread_outlined,
        assest: 'assets/subscribe.png',
        names: 'MEETING',
        color: Color(0xffEC80FD)),

    SecondContainer(
        icon: Icons.event,
        names: 'UPCOMING EVENTS', //paste_rounded
        assest: 'assets/events.png',
        color: Color(0xff80FDFD)),
    
    SecondContainer(
        icon: Icons.subscriptions_rounded,
        assest: 'assets/subscribe.png',
        names: 'SUBSCRIPTION',
        color: Color(0xffEC80FD)),

        

       SecondContainer(
        icon: Icons.add_home_outlined,
        assest: 'assets/books.webp',
        names: 'ADMIN',
        color: Color(0xffFD9680)),

   
      SecondContainer(// chnage here
        icon: Icons.offline_share, names: 'SOCIAL MEDIA',
         assest: 'assets/events.png',color: Color(0xff80FDFD)),
   
   

    // SecondContainer(
    // icon: Icons.shopping_cart_checkout_rounded,
    //  assest: 'assets/books.webp', names: 'VOUCHER', color: Color(0xffFD9680)),
    //  SecondContainer(
    //     icon: Icons.transform, names: 'RECEIPT',
    //      assest: 'assets/events.png',color: Color(0xff80FDFD)),

 
        // SecondContainer(
    //     icon: Icons.person_add_alt_sharp,
    //     assest: 'assets/newmember.jpg',
    //     names: 'NEW REGISTRATION',
    //     color: Color(0xff6FA6E7)),

    //  SecondContainer(
    //     icon: Icons.transform, names: 'REPORTS',
    //      assest: 'assets/events.png',color: Color(0xff80FDFD)),
  ];
  }

  // getNotifications 

  getNotifications()async{
    DBOperations dbop = new DBOperations();
    Database db = (await DBHelper.getInstance())!;
    notifications =  await dbop.getNotification(db);
    filterNotifications = notifications;
    notifyListeners();
  } 

  // call common apis

  
  callDesignationsApi()async{
 Default.designationdata = (await designationController.callApi())!;
 Default.meetingData = (await designationController.callGetMeetingApi())!;
//  Default.meetingData.add(GetAllMeetingType(
//   id: 0, meetingDescription: ""));
  }

  // Notifications

  gotoBookDetails(int id,BuildContext contex){
   contex.read<Bookcontroller>().viewDetailsPageByNatify(id);
  }

  gotoRulesDetails(int id,BuildContext contex){
   contex.read<RulesContoller>().viewDetailsPageByNatify(id);
  }

  gotoEventDetails(int id,BuildContext contex){
   contex.read<EventControler>().viewDetailsPageByNoti(id);
  }

  gotoProjectDetails(int id,BuildContext contex){
   contex.read<ProjectsCon>().gotoDetailsPage(id);
  }

  gotofuncDetails(int id,BuildContext contex){
   contex.read<FunRsPCont>().gotoDetailsPage(id);
  }

  gotoMeetingDetails(int id,BuildContext contex){
   contex.read<MeetingCon>().gotoMeetingDetails(id);
  }

  navigateScreen(int id, String name,BuildContext context){
    switch (name){
      case "book":{
        gotoBookDetails(id,context);
      }
      break;

      case "Rules":{
        gotoRulesDetails(id,context);
      }
      break;

      case "event":{
        gotoEventDetails(id,context);
      }
      break;

      case "Fund":{
        gotofuncDetails(id, context);
      }
      break;

      case "project":{
        gotoProjectDetails(id,context);
      }
      break;

      case "meeting":{
        gotoMeetingDetails(id,context);
      }
      break;
    }
  }

  setSeenTime(int id)async{
     DBOperations dbop = new DBOperations();
    Database db = (await DBHelper.getInstance())!;
    dbop.updateNotify(id,config.currentDateTime(),db);
  }

  deleteAllNotifications()async{
     DBOperations dbop = new DBOperations();
    Database db = (await DBHelper.getInstance())!;
     dbop.deleteNotifyAll(db);
    reset();
    notifyListeners();

    await localNotificationService.cancelNotifications();
    Get.back();
  }

//// 

// Get permissions
Future<PermissionStatus> getContactPermission() async {
    PermissionStatus permission = await Permission.contacts.status;
    if (permission != PermissionStatus.granted &&
        permission != PermissionStatus.permanentlyDenied) {
      PermissionStatus permissionStatus = await Permission.contacts.request();
      return permissionStatus;
    } else {
      return permission;
    }
  }


  // *** NOTIFICATIONS ***

       filterList(String v) {
    if (v.isNotEmpty) {
       filterNotifications = notifications
          .where((e) =>
              e.titile
                  .toString()
                  .toLowerCase()
                  .contains(v.toLowerCase()))
          .toList();
      notifyListeners();
    } else if (v.isEmpty) {
      filterNotifications = notifications;
      notifyListeners();
    }
  }

}

class SecondContainer {
  String names;
  String assest;
  IconData icon;
  Color color;
  int? viewcont = 0;

  SecondContainer(
      {required this.icon,
      required this.names,
      required this.color,
      required this.assest,
      this.viewcont});
}
