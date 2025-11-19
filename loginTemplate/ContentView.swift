//
//  ContentView.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 16/9/25.
//

import SwiftUI
import FirebaseAuth

struct ContentView: View {
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @State private var showCustomAlert: Bool = false
    @State private var alertMessage: String = ""
    @State private var loginMode: LoginMode = .social
    
    // This will check if we have a persisted login
    private var isPersistedLogin: Bool {
        UserDefaults.standard.bool(forKey: "isLoggedIn")
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if authViewModel.state == .signedIn ||
                    (isPersistedLogin && authViewModel.currentUser != nil) {
                    Home()
                } else {
                    switch loginMode {
                    case .social:
                        // ✅ Pasamos el binding
                        SocialLogin()
                    case .emailPassword:
                        // ✅ Pasamos el binding
                        SocialLogin()
                        
                    }
                }
            }
            .animation(.easeInOut, value: authViewModel.state)
        }
        .overlay {
            // Show loading indicator when ViewModel is loading
            if authViewModel.isLoading {
                LoadingView()
            }
        }
        //Original alert form
        /*.alert(item: errorBinding) { authError in
         Alert(
         title: Text("Error"),
         message: Text(authError.errorDescription ?? "An unknown error occurred"),
         dismissButton: .default(Text("OK"))
         )
         }*/
        .overlay {
            if showCustomAlert {
                CustomAlertView(message: alertMessage) {
                    withAnimation(.easeInOut) {
                        showCustomAlert = false
                        authViewModel.error = nil
                    }
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .zIndex(1)
            }
        }
        // MARK: - Observe AuthError and show custom alert
        .onChange(of: authViewModel.error?.localizedDescription) { newMessage in
            if let message = newMessage {
                alertMessage = message
                withAnimation(.easeInOut(duration: 0.5)) {
                    showCustomAlert = true
                }
            }
        }
    }
    
    // Map AuthError to an Identifiable error for alerts
    private var errorBinding: Binding<IdentifiableError?> {
        Binding<IdentifiableError?>(
            get: {
                guard let error = authViewModel.error else { return nil }
                return IdentifiableError(error: error)
            },
            set: { _ in authViewModel.error = nil }
        )
    }
}

// Helper for making errors identifiable for alerts
struct IdentifiableError: Identifiable {
    let id = UUID()
    let error: AuthError
    
    var errorDescription: String? {
        error.localizedDescription
    }
}

// Preview provider for Xcode previews
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthenticationViewModel(
                authRepository: FirebaseAuthRepository()
            ))
    }
}

