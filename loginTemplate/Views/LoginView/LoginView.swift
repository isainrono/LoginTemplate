//
//  LoginView.swift
//  RodMon
//
//  Created by Isain Rodriguez Noreña on 13/9/25.
//

import SwiftUI

/// Login View
struct LoginView: View {
    @Binding var showLogin: Bool
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var createAccount: Bool = false
    @State private var forgotPassword: Bool = false
    @State private var userNotVerified: Bool = false
    @State private var isPerforming: Bool = false
    @State private var alert: AlertModal = .init(message: "")
    @FocusState private var isFocused: Bool
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Button(action: { showLogin = false }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.Orange)
                    Text("Back")
                        .foregroundColor(.Orange)
                }
                
                
            }
            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome Back")
                    .font(.largeTitle)
                Text("Plase Sign in to continue")
                    .font(.callout)
            }
            .fontWeight(.medium)
            .padding(.top, 5)
            
            IconTextField(hint: "Email", symbol: "envelope", value: $email)
                .padding(.top, 15)
            IconTextField(hint: "Password", symbol: "lock", isPassword: true, value: $password)
            
            Button("Forgot Password?") {
                forgotPassword.toggle()
            }
            .padding(.top, 4)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .tint(.primary)
            
            TaskButton(title: "Sign In") {
                isFocused = false
                await signIn()
                try? await Task.sleep(for: .seconds(1))
                //alert.message = "There is not user with this email adress."
                //alert.show.toggle()
            } onStatusChange: { isLoading in
                isPerforming = isLoading
            }
            .disabled(!isSignInButtonEnabled)
            .padding(.top, 15)
            
            HStack(spacing: 4) {
                Text("Dont´t have an account?")
                
                Button("Sign Up Here") {
                    createAccount.toggle()
                }
                .underline()
            }
            .font(.callout)
            .fontWeight(.medium)
            .foregroundStyle(Color.primary)
            .frame(maxWidth: .infinity)
            
            Spacer(minLength: 0)
            
            /// Terms ans Privacity Links!
            ///
            VStack(spacing: 10) {
                
                HStack(spacing: 10) {
                    /*Link("Terms os Service", destination: URL(string: "https://apple.com")!)
                     .underline()*/
                    Button {
                        print("Privacy Policy Tapped")
                    } label: {
                        Text("Política de privacidad")
                            .font(.footnote)
                            .foregroundColor(.gray)
                    }
                    
                    Text("·")
                        .font(.footnote)
                        .foregroundColor(.gray)
                    
                    Button {
                        print("Términos y condiciones Tapped")
                    } label: {
                        Text("Términos y condiciones")
                            .font(.footnote)
                            .foregroundColor(.gray)
                    }
                }
                
                HStack {
                    Text("¿No tienes una cuenta?")
                        .font(.footnote)
                        .foregroundColor(.gray)
                    
                    Button {
                        print("Register Tapped")
                    } label: {
                        Text("Regístrate")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .center) // ⬅️ centrado horizontal
            .padding(.bottom)
            
            
            
            
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding([.horizontal, .top], 20)
        .padding(.bottom, isiOS26 ? 0 : 10)
        .allowsTightening(!isPerforming)
        .opacity(isPerforming ? 0.7 : 1)
        .sheet(isPresented: $createAccount){
            RegisterAccount()
                .presentationDetents([.height(400)])
                .presentationBackground(.background)
                .presentationCornerRadius(isiOS26 ? nil : 30)
        }
        .sheet(isPresented: $forgotPassword) {
            ForgotPasswordView()
                .presentationDetents([.height(230)])
                .presentationBackground(.background)
                .presentationCornerRadius(isiOS26 ? nil : 30)
        }
        .sheetAlert(
            isPresented: $userNotVerified,
            prominentSymbol: "envelope.badge",
            title: "Email Verification",
            message: "We have sent a verification eamil to your email address. Please verify your email address to continue.",
            buttonTitle: "Virified",
            buttonAction: {
                
            })
        .customAlert(_modal: $alert)
        .focused($isFocused)
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
    
    var isSignInButtonEnabled: Bool {
        !email.isEmpty && !password.isEmpty
    }
    
    // Helper methods
    private func signIn() {
        Task {
            await authViewModel.login(with: .emailAndPassword(
                email: email,
                password: password
            ))
            
            // Si hay error, mostrar alert
            if let error = authViewModel.error {
                alert.message = error.errorDescription ?? "Ha ocurrido un error"
                alert.show.toggle()
            }
        }
    }
}


struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView(showLogin: .constant(true))
            .previewDevice("iPhone 14 Pro")
    }
}

