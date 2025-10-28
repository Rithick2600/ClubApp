
import 'dart:io';
import 'package:clubapp/Constant/Configuration.dart';
import 'package:clubapp/Controllers/BookController.dart';
import 'package:clubapp/Controllers/CreationController/BookCreation.dart';
import 'package:clubapp/Controllers/CreationController/PendingAproval.dart';
import 'package:clubapp/Controllers/CreationController/ProjectCreation.dart';
import 'package:clubapp/Controllers/CreationController/RulesCreation.dart';
import 'package:clubapp/Controllers/DesignationController.dart';
import 'package:clubapp/Controllers/DonationsController.dart';
import 'package:clubapp/Controllers/EventsController.dart';
import 'package:clubapp/Controllers/LinkShareController.dart';
import 'package:clubapp/Controllers/Logincontroller.dart';
import 'package:clubapp/Controllers/MeetingCont.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:clubapp/Controllers/NewRegCon.dart';
import 'package:clubapp/Controllers/PanController.dart';
import 'package:clubapp/Controllers/Paymentcontroller.dart';
import 'package:clubapp/Controllers/ProjectsController.dart';
import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:clubapp/Controllers/RulesController.dart';
import 'package:clubapp/Controllers/SlpashController.dart';
import 'package:clubapp/Controllers/SubscriptionCon.dart';
import 'package:clubapp/Controllers/VoucherController.dart';
import 'package:clubapp/DB/DBHelper/DBHelper.dart';
import 'package:clubapp/DB/DBHelper/DBOperations.dart';
import 'package:clubapp/DB/DBModel/NoticationModel.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import 'Constant/AllRoutes.dart';
import 'Constant/Default.dart';
import 'Constant/LocalNotification.dart';
import 'Controllers/CreationController/EventCreatcont.dart';
import 'Controllers/CreationController/FundRaiscon.dart';
import 'Controllers/CreationController/MeetingCreateController.dart';
import 'Controllers/Dashboardcontroller.dart';
import 'Controllers/FundPCont.dart';
import 'Controllers/MeetingTypeDesignation.dart';
import 'Controllers/MemberEditController.dart';
import 'Pages/Splash/Screens/SlpashPage.dart';
import 'Themes/theme_manager.dart';
import 'Themes/themes_const.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  Database db = (await DBHelper.getInstance())!;
  Config config = new Config();
  DBOperations dboperations = new DBOperations();


  NotificationModel notify = NotificationModel(
      docEntry: int.parse(message.data['id'].toString() == 'null'
          ? '0'
          : message.data['id'].toString()),
      titile:
          //message.data['msgTitle'].toString(),
          message.notification!.title,
      description:
          //message.data['msgBody'].toString(),
          message.notification!.body!,
      receiveTime: config.currentDateTime(),
      seenTime: '',
      imgUrl: '',
      naviScn: message.data['navigation'].toString());
  List<NotificationModel> data = [];
  data.add(notify);
  dboperations.insertNotification(data, db);
  if (Platform.isIOS) {
    int? count = await dboperations.getUnSeenNotificationCount(db);
    FlutterAppBadger.updateBadgeCount(count ?? 0);
  }
}

LocalNotificationService localNotificationService = LocalNotificationService();
onReciveFCM() async {
  Database db = (await DBHelper.getInstance())!;
  Config config = new Config();
  DBOperations dboperations = new DBOperations();
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    // if (message.notification != null) {
    await localNotificationService.Shownoti(
      title: message.notification!.title,
      body: message.notification!.body,
      // payload:
    ); 

    NotificationModel notify = NotificationModel(
        docEntry: int.parse(message.data['id'].toString() == 'null'
            ? '0'
            : message.data['id'].toString()),
        titile:
            //message.data['msgTitle'].toString(),
            message.notification!.title,
        description:
            //message.data['msgBody'].toString(),
            message.notification!.body!,
        receiveTime: config.currentDateTime(),
        seenTime: '',
        imgUrl: '',
        naviScn: message.data['navigation'].toString());
    List<NotificationModel> data = [];
    data.add(notify);
    dboperations.insertNotification(data, db);
    // }
    if (Platform.isIOS) {
      int? count = await dboperations.getUnSeenNotificationCount(db);
      FlutterAppBadger.updateBadgeCount(count ?? 0);
    }
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await localNotificationService.init();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  onReciveFCM();
  HttpOverrides.global = MyHttpOverrides();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

Future<String> getMeetingTypes(int value) async {
  String res = '';
  DesignationController designationController = DesignationController();

  Default.meetingData = (await designationController.callGetMeetingApi())!;

  for (int i = 0; i < Default.meetingData.length; i++) {
    if (value == Default.meetingData[i].id) {
      res = Default.meetingData[i].meetingDescription;
      return res.replaceAll(" ", "");
    }
  }
  return res;
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeManager()),
        ChangeNotifierProvider(create: (_) => Splashcon()),
        ChangeNotifierProvider(create: (_) => LoginCon()),
        ChangeNotifierProvider(create: (_) => ProjectsCon()),
        ChangeNotifierProvider(create: (_) => NewRegCon()),
        ChangeNotifierProvider(create: (_) => MembersCon()),
        ChangeNotifierProvider(create: (_) => Bookcontroller()),
        ChangeNotifierProvider(create: (_) => RulesCreationContoller()),
        ChangeNotifierProvider(create: (_) => EventControler()),
        ChangeNotifierProvider(create: (_) => MeetingCon()),
        ChangeNotifierProvider(create: (_) => Vouchercont()),
        ChangeNotifierProvider(create: (_) => ReceiptCon()),
        ChangeNotifierProvider(create: (_) => SubscriptionCon()),
        ChangeNotifierProvider(create: (_) => BookCrtCon()),
        ChangeNotifierProvider(create: (_) => RulesContoller()),
        ChangeNotifierProvider(create: (_) => ProjectCrtCon()),
        ChangeNotifierProvider(create: (_) => EventCrtCon()),
        ChangeNotifierProvider(create: (_) => DashboardCon()),
        ChangeNotifierProvider(create: (_) => PendingAprovalCon()),
        ChangeNotifierProvider(create: (_) => MeetingCreatCon()),
        ChangeNotifierProvider(create: (_) => FundRaisCrtCon()),
        ChangeNotifierProvider(create: (_) => FunRsPCont()),
        ChangeNotifierProvider(create: (_) => MemberEditCon()),
        ChangeNotifierProvider(create: (_) => DesignationController()),
        ChangeNotifierProvider(create: (_) => PanController()),
        ChangeNotifierProvider(create: (_) => MeetingTypeDesignation()),
        ChangeNotifierProvider(create: (_) => DonationController()),
        ChangeNotifierProvider(create : (_) => PaymentContoler()),
        ChangeNotifierProvider(create: (_) => LinkshareContoller()),
      ],
      child: Consumer<ThemeManager>(builder: (context, themes, Widget? child) {
        return GetMaterialApp(
            title: 'Club APP',
            debugShowCheckedModeBanner: false,
            theme: themes.selectedTheme == 'merron'
                ? merronTheme(context)
                : themes.selectedTheme == 'blue'
                    ? blueTheme(context)
                    : orangeTheme(context),
              home: const SplashPage(),
              getPages: Routes.allRoutes,
            // builder: (context, child) {
            //   return MediaQuery(
            //       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            //       child: child!);
            // }
            
            );
      }),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 400,
              child: Stack(
                children: <Widget>[
                  Positioned(
                    top: -40,
                    height: 400,
                    width: width,
                    child: Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage('assets/background.png'),
                              fit: BoxFit.fill)),
                    ),
                  ),
                  Positioned(
                      height: 400,
                      width: width + 20,
                      child: Container(
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/background-2.png'),
                                fit: BoxFit.fill)),
                      ))
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    "Login",
                    style: TextStyle(
                        color: Color.fromRGBO(49, 39, 79, 1),
                        fontWeight: FontWeight.bold,
                        fontSize: 30),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(196, 135, 198, .3),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          )
                        ]),
                    child: Column(
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom:
                                      BorderSide(color: Colors.grey.shade300))),
                          child: TextField(
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Username",
                                hintStyle: TextStyle(color: Colors.grey)),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(10),
                          child: TextField(
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Password",
                                hintStyle: TextStyle(color: Colors.grey)),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                      child: Text(
                    "Forgot Password?",
                    style: TextStyle(color: Color.fromRGBO(196, 135, 198, 1)),
                  )),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    height: 50,
                    margin: EdgeInsets.symmetric(horizontal: 60),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Color.fromRGBO(49, 39, 79, 1),
                    ),
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Center(
                      child: Text(
                    "Create Account",
                    style: TextStyle(color: Color.fromRGBO(49, 39, 79, .6)),
                  )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
