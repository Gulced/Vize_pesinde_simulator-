import AudioToolbox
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
    // System sounds only, so the app ships no audio files. They follow the silent switch.
    let sound = FlutterMethodChannel(name: "visa_quest/sound", binaryMessenger: registrar.messenger())
    sound.setMethodCallHandler { call, result in
      guard call.method == "play", let cue = call.arguments as? String else {
        result(FlutterMethodNotImplemented); return
      }
      let ids: [String: SystemSoundID] = ["tap": 1104, "good": 1025, "bad": 1053]
      if let id = ids[cue] { AudioServicesPlaySystemSound(id) }
      result(nil)
    }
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
