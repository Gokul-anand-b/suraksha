import UIKit
import Flutter
import GoogleMaps   // ✅ Import Google Maps

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // ✅ Provide your iOS API key here
    GMSServices.provideAPIKey("AIzaSyAeEngZdHNYKoHa8muWHo98J_HHRgNNPD")

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
