import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Set up MethodChannel for brand information
    if let controller = window?.rootViewController as? FlutterViewController {
      let brandChannel = FlutterMethodChannel(
        name: "com.example.flutter_meetup_whitelabel/brand",
        binaryMessenger: controller.binaryMessenger)
      brandChannel.setMethodCallHandler({
        [weak self] (call: FlutterMethodCall, result: FlutterResult) -> Void in
        guard call.method == "getBrand" else {
          result(FlutterMethodNotImplemented)
          return
        }

        // Get brand from Info.plist or build configuration
        let brand = Bundle.main.object(forInfoDictionaryKey: "AppBrand") as? String ?? "willys"
        result(brand)
      })
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
