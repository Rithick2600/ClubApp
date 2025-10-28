import UIKit
import Flutter
import FirebaseCore
import FirebaseMessaging
import flutter_local_notifications
@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        FirebaseApp.configure()
    FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
        GeneratedPluginRegistrant.register(with: registry)
    }

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    }        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)

    }
    
    // override func application(
    //         _ application: UIApplication,
    //         didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data )
    //     {
    //         Messaging.messaging().apnsToken = deviceToken
    //         print("Tokens1: \(deviceToken.map({String(format: "%02x", $0)}).joined())")
    //         super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
    //     }
} 
