//
//  SocialLogin.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 27/9/25.
//

import SwiftUI
import AVKit

struct SocialLogin: View {

    @State var showOTPView = false
    @State var showLogin = false
    
    var body: some View {
        ZStack {
            // Fondo de video
            VideoBackground()
            
            VStack {
                Spacer()
                
                // Contenedor con esquinas redondeadas arriba
                VStack(spacing: 24) {
                    Spacer()
                    SocialLogins(
                        showOTPView: $showOTPView,
                        showLogin: $showLogin
                    )
                }
                .padding(.vertical, 40)
                .frame(maxWidth: .infinity, maxHeight: 290)
                .background(
                    RoundedCorners(color: .black, tl: 50, tr: 60, bl: 0, br: 0)
                        .shadow(radius: 5)
                        .ignoresSafeArea(edges: .bottom)
                )
            }
        }
        // Fullscreen modals controlados desde aquí
        .fullScreenCover(isPresented: $showOTPView) {
            OTPKit(showOTPView: $showOTPView, onComplete: {
                showOTPView = false
                print("OTP verification completed ✅")
            })
        }
        .fullScreenCover(isPresented: $showLogin) {
            // ✅ Pasamos el binding correctamente
            //Login(showOTPView: $showOTPView, showLogin: $showLogin)
            LoginView(showLogin: $showLogin)
        }
    }
}


struct SocialLogin_Previews: PreviewProvider {
    static var previews: some View {
        SocialLogin()
            .environmentObject(
                AuthenticationViewModel(
                    authRepository: FirebaseAuthRepository()
                )
            )
            .previewDisplayName("Social Login Preview")
    }
}

