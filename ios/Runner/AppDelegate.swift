import UIKit
import Flutter
import FBSDKCoreKit

@main
@objc class AppDelegate: FlutterAppDelegate {

    // Override the application(_:didFinishLaunchingWithOptions:) method
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Enable Facebook SDK logging for debugging
        Settings.shared.loggingBehaviors = [.networkRequests, .informational]
        // Initialize Facebook SDK
        ApplicationDelegate.shared.application(
            application,
            didFinishLaunchingWithOptions: launchOptions
        )
        
        // Register Flutter plugins
        GeneratedPluginRegistrant.register(with: self)
        
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    // Override the application(_:open:options:) method for handling URLs
    override func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        // Handle Facebook URLs
        if ApplicationDelegate.shared.application(app, open: url, options: options) {
            return true
        }
        
        // Handle other URLs (if needed)
        return super.application(app, open: url, options: options)
    }
}


