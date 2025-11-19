//
//  loginTemplateApp.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 16/9/25.
//

import SwiftUI
import Firebase
import GoogleSignIn
import FirebaseAuth


@main
struct loginTemplateApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    // Create the auth repository
    @StateObject var authViewModel = AuthenticationViewModel(
        authRepository: FirebaseAuthRepository()
    )
    
    private func setupAppearance() {
        // Set up any global UI appearance settings
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        // Use the accent color for the navigation bar title
        let orangeColor = UIColor(named: "Orange")
        appearance.titleTextAttributes = [.foregroundColor: orangeColor ?? .systemOrange]
        appearance.largeTitleTextAttributes = [.foregroundColor: orangeColor ?? .systemOrange]
        
        // Apply the appearance settings
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    
    init() {
        // Configure Firebase
        //FirebaseApp.configure()
        
        // Additional setup if needed
        setupAppearance()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .onOpenURL { url in
                    // Handle deep links, such as those from Google Sign-In
                    GIDSignIn.sharedInstance.handle(url)
                }
        }
    }
    
    
}

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        // Configure Firebase
        FirebaseApp.configure()
        
        
        return true
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        #if DEBUG
        Auth.auth().setAPNSToken(deviceToken, type: .sandbox)
        #else
        Auth.auth().setAPNSToken(deviceToken, type: .prod)
        #endif
    }
    
    /// Phone Auth Requires didReceiveNotification delegate Method!
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        /// Handling Silent Firebase Notification
        if Auth.auth().canHandleNotification(userInfo) {
            completionHandler(.noData)
        }
    }
}

