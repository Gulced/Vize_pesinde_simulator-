import AudioToolbox
import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var music: AVAudioPlayer?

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
    // The loop arrives as WAV bytes. Ambient: it mixes with other audio and follows the silent switch.
    let musicChannel = FlutterMethodChannel(name: "visa_quest/music", binaryMessenger: registrar.messenger())
    musicChannel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "play":
        guard let wav = call.arguments as? FlutterStandardTypedData,
          let player = try? AVAudioPlayer(data: wav.data) else {
          result(FlutterError(code: "invalid_arguments", message: "Bad audio", details: nil)); return
        }
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
        player.numberOfLoops = -1
        player.volume = 0.35
        player.play()
        self?.music = player
        result(nil)
      case "stop":
        self?.music?.stop()
        self?.music = nil
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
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
