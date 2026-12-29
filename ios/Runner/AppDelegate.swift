import AudioToolbox
import AVFoundation
import Flutter
import Network
import StoreKit
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var music: AVAudioPlayer?
  private let path = NWPathMonitor()
  private var updates: Task<Void, Never>?

  private static func owns(_ id: String) async -> Bool {
    for await entitlement in Transaction.currentEntitlements {
      if case .verified(let transaction) = entitlement,
        transaction.productID == id, transaction.revocationDate == nil { return true }
    }
    return false
  }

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
    // Local notifications only: nothing leaves the phone. Permission is asked when the
    // player first wants to be told.
    let notify = FlutterMethodChannel(name: "visa_quest/notify", binaryMessenger: registrar.messenger())
    notify.setMethodCallHandler { call, result in
      guard let args = call.arguments as? [String: Any], let id = args["id"] as? String else {
        result(FlutterError(code: "invalid_arguments", message: "Missing id", details: nil)); return
      }
      let center = UNUserNotificationCenter.current()
      switch call.method {
      case "schedule":
        guard let title = args["title"] as? String, let body = args["body"] as? String,
          let seconds = args["seconds"] as? Int else {
          result(FlutterError(code: "invalid_arguments", message: "Bad notification", details: nil)); return
        }
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
          guard granted else { DispatchQueue.main.async { result(false) }; return }
          let content = UNMutableNotificationContent()
          content.title = title
          content.body = body
          content.sound = .default
          let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(max(seconds, 1)), repeats: false)
          center.add(UNNotificationRequest(identifier: id, content: content, trigger: trigger)) { error in
            DispatchQueue.main.async { result(error == nil) }
          }
        }
      case "cancel":
        center.removePendingNotificationRequests(withIdentifiers: [id])
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    }
    // The one purchase: no adverts, bought once. StoreKit keeps the record.
    let premium = FlutterMethodChannel(name: "visa_quest/premium", binaryMessenger: registrar.messenger())
    premium.setMethodCallHandler { call, result in
      let id = (Bundle.main.bundleIdentifier ?? "") + ".premium"
      Task { @MainActor in
        switch call.method {
        case "offer":
          var reply: [String: Any] = ["owned": await Self.owns(id)]
          if let product = try? await Product.products(for: [id]).first {
            reply["price"] = product.displayPrice
          }
          result(reply)
        case "buy":
          guard let product = try? await Product.products(for: [id]).first,
            case .success(let outcome)? = try? await product.purchase(),
            case .verified(let transaction) = outcome else { result(false); return }
          await transaction.finish()
          result(true)
        case "restore":
          try? await AppStore.sync()
          result(await Self.owns(id))
        default: result(FlutterMethodNotImplemented)
        }
      }
    }
    // Purchases approved later, such as by a parent, are settled here.
    updates = Task {
      for await update in Transaction.updates {
        if case .verified(let transaction) = update { await transaction.finish() }
      }
    }
    // Web pages of our own, such as the privacy page, open in the browser.
    let link = FlutterMethodChannel(name: "visa_quest/link", binaryMessenger: registrar.messenger())
    link.setMethodCallHandler { call, result in
      guard call.method == "open", let address = call.arguments as? String,
        let url = URL(string: address), url.scheme == "https" else { result(false); return }
      UIApplication.shared.open(url) { opened in result(opened) }
    }
    path.start(queue: DispatchQueue(label: "visa_quest.network"))
    let network = FlutterMethodChannel(name: "visa_quest/network", binaryMessenger: registrar.messenger())
    network.setMethodCallHandler { [weak self] call, result in
      guard call.method == "online" else { result(FlutterMethodNotImplemented); return }
      result(self?.path.currentPath.status == .satisfied)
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
