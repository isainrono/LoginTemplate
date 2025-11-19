//
//  OTPVerificationView.swift
//  MobileOTPLogin
//
//  Created by Balaji Venkatesh on 26/08/25.
//

import SwiftUI
import Firebase
import FirebaseAuth

struct OTPVerificationView: View {
    var fullNumber: String
    var onComplete: () -> ()
    @Environment(\.dismiss) var dismiss
    /// View Properties
    @State private var isOTPSent: Bool = false
    @State private var isOTPTaskTriggered: Bool = false
    @State private var authID: String = ""
    @State private var otpCode: String = ""
    /// Alert Properties
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false
    @FocusState private var isFocused: Bool
    var body: some View {
        ZStack {
            if isOTPSent {
                VStack(alignment: .leading, spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Verification")
                            .font(.largeTitle)
                        
                        HStack(spacing: 4) {
                            Text("Enter the 6-digit code.")
                                .font(.callout)
                            
                            /// Add a resent button here, if you wish so!
                        }
                    }
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .overlay(alignment: .trailing) {
                        /// Close Button
                        Button("", systemImage: "xmark.circle.fill") {
                            dismiss()
                        }
                        .font(.title)
                        .tint(.gray)
                        .offset(x: 10, y: -15)
                    }
                    .padding(.top, 10)
                    
                    /// Since Firebase Sends Six digit Code!
                    VerificationField(type: .six, value: $otpCode) { code in
                        if code.count == 6 {
                            return await verifyOTP(code: code)
                        }
                        return .typing
                    }
                    .allowsHitTesting(false)
                    .padding(.top, 12)
                }
                .padding(20)
                .geometryGroup()
                .transition(.blurReplace)
            } else {
                VStack(spacing: 12) {
                    /// Simple Looping Animation till we send the OTP using PhaseAnimator API
                    let symbols = ["iphone", "ellipsis.message.fill", "paperplane.fill"]
                    PhaseAnimator(symbols) { symbol in
                        Image(systemName: symbol)
                            .font(.system(size: 100))
                            .contentTransition(.symbolEffect)
                            .frame(width: 150, height: 150)
                    } animation: { _ in
                            .linear(duration: 1.2)
                    }
                    .frame(height: 150)
                    
                    Text("Sending Verification Code...")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
                /// Animates as a whole view, rather than animating each individual leaf view!
                .geometryGroup()
                .transition(.blurReplace)
            }
        }
        .presentationDetents([.height(190)])
        .presentationBackground(.background)
        /// Since iOS 26 automatically adjusts corner radius according to it's device corner radius!
        .presentationCornerRadius(isiOS26 ? nil : 30)
        .interactiveDismissDisabled()
        .task {
            guard !isOTPTaskTriggered else { return }
            isOTPTaskTriggered = true
            do {
                try await Task.sleep(for: .seconds(2))
                try await sendOTP()
                isOTPSent = true
                isFocused = true
            } catch {
                print("aqui esta el error\(error)")
                alertMessage = error.localizedDescription
                showAlert = true
            }
        }
        .animation(.snappy(duration: 0.25, extraBounce: 0), value: isOTPSent)
        .focused($isFocused)
        .alert("Something Went Wrong!", isPresented: $showAlert) {
            Button("Dismiss", role: .cancel) {
                /// Closing the Verification Sheet!
                if !isOTPSent {
                    dismiss()
                }
            }
        } message: {
            Text(alertMessage)
        }
    }
    
    private func sendOTP() async throws {
        let provider = PhoneAuthProvider.provider()
        let authID = try await provider.verifyPhoneNumber(fullNumber)
        self.authID = authID
    }
    
    private func verifyOTP(code: String) async -> TypingState {
        isFocused = false
        do {
            let credential = PhoneAuthProvider.provider().credential(withVerificationID: authID, verificationCode: code)
            let _ = try await Auth.auth().signIn(with: credential)
            /// YOUR CUSTOM CODE HERE
            print("Sucess")
            /// Closing Sheet
            dismiss()
            /// Optional: Allowing to have sheet animation
            try? await Task.sleep(for: .seconds(0.25))
            onComplete()
            return .valid
        } catch {
            isFocused = true
            /// You can even show alert here, But I don't want to!
            return .invalid
        }
    }
    
    private var isiOS26: Bool {
        if #available(iOS 26, *) {
            return true
        }
        return false
    }
}
