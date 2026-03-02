import UIKit
import Flutter
import AppTrackingTransparency
//import Firebase

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    
//    if #available(iOS 14, *) {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//            ATTrackingManager.requestTrackingAuthorization { status in
//                //If you want to do something with the pop-up
//            }
//        }
//     }
      
//      FlutterDownloaderPlugin.setPluginRegistrantCallback(registerPlugins)
    
//    FirebaseApp.configure() //add this before the code below
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
