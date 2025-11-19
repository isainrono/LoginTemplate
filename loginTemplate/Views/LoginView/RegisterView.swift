//
//  RegisterView.swift
//  RodMon
//
//  Created by Isain Rodriguez Noreña on 13/9/25.
//

import SwiftUI

/// Registration View
struct RegisterAccount: View {
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var passwordConfirmation: String = ""
    @State private var isPerforming: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Spacer()
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Let`s Get Started!")
                    .font(.title)
                Text("It`s quick and easy!")
                    .textScale(.secondary)
            }
            .fontWeight(.medium)
            .padding(.top, 5)
            
            IconTextField(hint: "Email", symbol: "envelope", value: $email)
                .padding(.top, 15)
            IconTextField(hint: "Password", symbol: "lock", isPassword: true, value: $password)
            
            IconTextField(hint: "Confirma Password", symbol: "lock", isPassword: true, value: $passwordConfirmation)
            
            
            TaskButton(title: "Create Account") {
                try? await Task.sleep(for: .seconds(5))
            } onStatusChange: { isLoading in
                isPerforming = isLoading
            }
            .disabled(!isSignInButtonEnabled)
            .padding(.top, 15)

            
            Spacer(minLength: 0)
            
            /// Terms ans Privacity Links!
            
            /*HStack(spacing: 4) {
                Link("By creating an account you agree to our Terms and Privacy Policy", destination: URL(string: "https://apple.com")!)
                    .font(.caption)
                    .foregroundStyle(Color.primary.secondary).fixedSize(horizontal: false, vertical: true)
                    .multilineTextAlignment(.center)
                    .underline()
                

            }
            .font(.callout)
            .fontWeight(.medium)
            .foregroundStyle(Color.primary.secondary)
            .frame(maxWidth: .infinity)*/
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding([.horizontal, .top], 20)
        .padding(.bottom, isiOS26 ? 0 : 10)
        .allowsTightening(!isPerforming)
        .opacity(isPerforming ? 0.7 : 1)
    }
    
    var isSignInButtonEnabled: Bool {
        !email.isEmpty && !password.isEmpty
    }
}

