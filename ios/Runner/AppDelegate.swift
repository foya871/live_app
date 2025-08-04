
import UIKit
//import tencent_cloud_chat_push
//import CallKit
import Flutter
import TIMPush
//import TUIVoIPExtension
import Flutter
import tencent_cloud_chat_push
import tencent_effect_flutter
import tencent_trtc_cloud

@main
@objc class AppDelegate: FlutterAppDelegate {
    //    var apnsData:Data?
    //    var vpData:Data?
    var methodChannel:FlutterMethodChannel?
    var flutterviewController:FlutterViewController?
 
    // func pushRegistry(_ registry: PKPushRegistry, didUpdate pushCredentials: PKPushCredentials, for type: PKPushType) {}
    // //    // 处理 VoIP 通知
    // func pushRegistry(_ registry: PKPushRegistry, didReceiveIncomingPushWith payload: PKPushPayload, for type: PKPushType) {
    //     let caller = payload.dictionaryPayload["caller"] as? String
    //     // 初始化 TRTC 引擎并弹出通话界面
    //     DispatchQueue.main.async {
    //         //            let trtc = TRTCCloud.sharedInstance()
    //         //            trtc.enterRoom(params, appScene: .videoCall)
    //         // 展示 CallKit 界面（iOS 13+ 必须）
    //         if #available(iOS 14.0, *) {
    //             let config = CXProviderConfiguration()
    //             let provider = CXProvider(configuration: config)
    //             let update = CXCallUpdate()
    //             update.remoteHandle = CXHandle(type: .generic, value: caller ?? "Unknown")
    //             provider.reportNewIncomingCall(with: UUID(), update: update) { _ in }
    //         } else {
    //             // Fallback on earlier versions
    //         }
            
    //     }
    // }
    //
    //     ///VPtoken
    //    func uploadVpToken() {
    //        guard let deviceToken = self.vpData else {
    //            return;
    //        }
    //
    //
    //        let tokenString = deviceToken.reduce("", {$0 + String(format: "%02X", $1)})
    //        //C77CA21700A413782815B41065BF6FAE62F0027AD633D13933A79A6086D5E436
    //        print("deviceToken: \(tokenString)")
    //        let  config = V2TIMVOIPConfig()
    //        config.token = deviceToken
    //        // // voip kDebugMode ? 15209 : 15208,
    ////        config.certificateID = 15209;
    //        config.certificateID = 15208;
    //        V2TIMManager.sharedInstance().setVOIP(config) {
    //            print("VoIP Token 上报成功")
    //        } fail: { code,error in
    //            print("VoIP Token 上传失败！\(code)>>>>\(String(describing: error))")
    //        }
    //    }
    
    //    func uploadApnsToken() {
    //        guard let deviceToken = self.apnsData else {
    //            return;
    //        }
    //        let config = V2TIMAPNSConfig()
    //        config.token = deviceToken
    //        //        config.businessID = 15210
    //        config.businessID = 15212
    //        V2TIMManager.sharedInstance().setAPNS(config, succ: {
    //            print("APNs Token 上报成功")
    //        }, fail: { code, desc in
    //            print("APNs Token 上传失败！\(code)>>>>\(String(describing: desc))")
    //
    //        })
    //    }
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
//        flutterviewController = application.windows.first?.rootViewController as? FlutterViewController
//        methodChannel = FlutterMethodChannel(name: "com.method.wdz", binaryMessenger: flutterviewController!.binaryMessenger)
//        methodChannel?.setMethodCallHandler({ call, result in
//            if(call.method == "push_init_done" ){
//                //                self.uploadVpToken();
//                //                        self.uploadApnsToken();
//                TUIVoIPExtension.setCertificateID(15208)
//            }
//        })
        //        registerAPNs()
        GeneratedPluginRegistrant.register(with: self)

        // 美颜
        let instance = XmagicProcesserFactory()
        TencentTRTCCloud.register(customBeautyProcesserFactory: instance)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
//    override func application(_ application: UIApplication, continue userActivity: NSUserActivity, restorationHandler: @escaping ([any UIUserActivityRestoring]?) -> Void) -> Bool {
//        TUIVoIPExtension.call(userActivity)
//        return true
//    }
    //    //MARK:-APNS
    //    //
    //    //    // 注册 APNs 推送
    //    func registerAPNs() {
    //        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
    //            guard granted else { return }
    //            DispatchQueue.main.async {
    //                UIApplication.shared.registerForRemoteNotifications()
    //            }
    //        }
    //    }
    //    //
    //    //      // 处理 APNs 设备 Token
    //    override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    //        let tokenString = deviceToken.reduce("", {$0 + String(format: "%02X", $1)})
    //        apnsData = deviceToken
    //        ///23FB8B03FEC879FA448EF7D0781C4C33A5249E1356E3B43D7AEDB729B5BB8A90
    //        print(tokenString);
    //    }
    
}


//_______________________________________________________________________________________________________________
// MARK: - APns推送
extension AppDelegate:TIMPushDelegate {
    
    @objc func businessID() -> Int32 {
        return 15212;
    }
    
    @objc func applicationGroupID() -> String {
        return TencentCloudChatPushFlutterModal.shared.kAPNSApplicationGroupID;
    }
    
    @objc func onRemoteNotificationReceived(_ notice: String?) -> Bool {
        TencentCloudChatPushPlugin.shared.tryNotifyDartOnNotificationClickEvent(notice)
        return true
    }
}
