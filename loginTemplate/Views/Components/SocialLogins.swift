//
//  SocialLogins.swift
//
//

import SwiftUI
import AuthenticationServices

struct SocialLogins: View {
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    // 🔑 Bindings para que SocialLogin controle la navegación
    @Binding var showOTPView: Bool
    @Binding var showLogin: Bool
    
    var body: some View {
        VStack(spacing: 10) {
            
            // Google Sign In
            Button {
                Task { await signInWithGoogle() }
            } label: {
                SocialButtonLabel(icon: Image("GoogleIcon"), text: "Continue with Google")
            }
            
            // Apple Sign In
            Button {
                Task {
                    do { try await signInWithApple() }
                    catch { print("❌ Error: \(error.localizedDescription)") }
                }
            } label: {
                SocialButtonLabel(icon: Image(systemName: "applelogo"), text: "Continue with Apple")
            }
            
            // Phone Sign In
            Button { showOTPView = true } label: {
                SocialButtonLabel(icon: Image(systemName: "phone.fill"), text: "Continue with phone")
            }
            
            // Other options → abre Login()
            Button { showLogin = true } label: {
                SocialButtonLabel(icon: nil, text: "Continue other options")
            }
        }
        .padding(.horizontal, 30)
        .padding(.bottom, 0)
    }
    
    private func signInWithGoogle() async {
        await authViewModel.login(with: .signInWithGoogle)
    }
    
    private func signInWithApple() async {
        await authViewModel.login(with: .signInWithApple)
    }
}

// 🔹 Reutilizamos este label para todos los botones
struct SocialButtonLabel: View {
    var icon: Image?
    var text: String
    
    var body: some View {
        HStack {
            if let icon = icon {
                icon.resizable().frame(width: 15, height: 15)
            }
            Text(text)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .foregroundColor(.white)
        .background(Color.black)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.white, lineWidth: 1)
        )
    }
}

struct SocialLogins_Previews: PreviewProvider {
    struct PreviewWrapper: View {
        @State private var showOTP = false
        @State private var showLogin = false
        
        var body: some View {
            SocialLogins(showOTPView: $showOTP, showLogin: $showLogin)
                .environmentObject(AuthenticationViewModel(
                    authRepository: FirebaseAuthRepository()
                ))
        }
    }
    
    static var previews: some View {
        PreviewWrapper()
            .padding()
            .background(Color.gray.opacity(0.2))
    }
}
