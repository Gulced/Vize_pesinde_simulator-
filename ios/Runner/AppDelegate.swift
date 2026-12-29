import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "VisaQuestStorage") else { return }
    let channel = FlutterMethodChannel(name: "visa_quest/storage", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard let args = call.arguments as? [String: String], let key = args["key"], key.hasPrefix("visa_quest.") else {
        result(FlutterError(code: "invalid_arguments", message: "Invalid storage key", details: nil)); return
      }
      switch call.method {
      case "read": result(UserDefaults.standard.string(forKey: key))
      case "write":
        guard let value = args["value"] else {
          result(FlutterError(code: "invalid_arguments", message: "Missing value", details: nil)); return
        }
        UserDefaults.standard.set(value, forKey: key)
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    }
  }
}
