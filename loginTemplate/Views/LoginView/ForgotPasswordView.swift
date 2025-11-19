//
//  ForgotPasswordView.swift
//  RodMon
//
//  Created by Isain Rodriguez Noreña on 13/9/25.
//

import SwiftUI


// MARK: - ForgotPasswordView
struct ForgotPasswordView: View {
    @State private var emailAdress: String = ""
    @State private var isPerforming: Bool = false
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @State private var alert: AlertModal = .init(message: "")
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Forgot Password?")
                    .font(.title)
                Text("Don't worry! We can help you reset your password.")
                    .textScale(.secondary)
                    .foregroundStyle(.gray)
            }
            .fontWeight(.medium)
            
            IconTextField(hint: "Email Address", symbol: "envelope", value: $emailAdress)
                .padding(.top, 10)
            
            TaskButton(title: "Send Reset Link") {
                await resetPassword()
            }
            .disabled(emailAdress.isEmpty || isPerforming) // Solo desactiva botón
            .padding(.top, 5)
            
        }
        .padding(.horizontal, 20)
        .padding(.top, 25)
        .opacity(isPerforming ? 0.7 : 1)
        .customAlert(_modal: $alert)
    }
    
    // MARK: - Función de reset
    private func resetPassword() {
        Task {
            isPerforming = true
            
            // Cerrar teclado antes del alert
            hideKeyboard()
            
            await authViewModel.sendPasswordReset(email: emailAdress)
            
            isPerforming = false
            
            if let error = authViewModel.error {
                alert.icon = "exclamationmark.triangle.fill"
                alert.iconColor = .red
                alert.title = "Error"
                alert.message = error.errorDescription ?? "Ha ocurrido un error"
                alert.show = true
                alert.action = nil
            } else {
                alert.icon = "checkmark.circle.fill"
                alert.iconColor = .green
                alert.title = "Email Sent!!"
                alert.message = "Check your email spam folder"
                alert.show = true
                alert.action = {
                    dismiss() // Cerrar ForgotPasswordView
                }
            }
        }
    }
}

