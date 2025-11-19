//
//  OTPKit.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 16/9/25.
//

import SwiftUI

struct OTPKit: View {
    
    @Binding var showOTPView:Bool
    var onComplete: () -> ()
    /// View Properties
    @State private var countryCode: CountryCodePicker.Country?
    @State private var mobileNumber: String = ""
    @State private var showVerificationView: Bool = false
    @FocusState private var isFocused: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                Button(action: { showOTPView = false }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.Orange)
                    Text("Back")
                        .foregroundColor(.Orange)
                }
                .padding()
                
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome Back")
                    .font(.largeTitle)
                
                Text("Please Verify your Mobile Number to continue.")
                    .font(.callout)
            }
            .fontWeight(.medium)
            .padding(.top, 5)
            
            /// Custom Text Field
            HStack(spacing: 8) {
                Group {
                    CountryCodePicker(selection: $countryCode)
                    
                    HStack(spacing: 5) {
                        Image(systemName: "phone.fill")
                            .font(.callout)
                            .foregroundStyle(.gray)
                            .frame(width: 30)
                        
                        TextField("Mobile Number", text: $mobileNumber)
                            .textContentType(.telephoneNumber)
                            .keyboardType(.phonePad)
                    }
                    .padding(.horizontal, 12)
                }
                .frame(height: 50)
                .background(.ultraThinMaterial)
                .clipShape(.capsule)
            }
            .padding(.top, 10)
            
            Button {
                isFocused = false
                showVerificationView = true
            } label: {
                Text("Get OTP")
                    .font(.callout)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .foregroundStyle(.background)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .tint(.primary)
            /// Add more check according to your needs!
            .disabled(mobileNumber.isEmpty)

            Spacer(minLength: 0)
            
            /// YOUR LINKS!
            HStack(spacing: 4) {
                Link("Terms of Service", destination: URL(string: "https://apple.com")!)
                    .underline()
                
                Text("&")
                
                Link("Privacy Policy", destination: URL(string: "https://apple.com")!)
                    .underline()
            }
            .font(.callout)
            .fontWeight(.medium)
            .foregroundStyle(Color.primary.secondary)
            .frame(maxWidth: .infinity)
        }
        .padding([.horizontal, .top], 20)
        .padding(.bottom, 10)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background {
            Color.clear
                .contentShape(.rect)
                .onTapGesture {
                    isFocused = false
                }
        }
        .focused($isFocused)
        .sheet(isPresented: $showVerificationView) {
            OTPVerificationView(fullNumber: fullMobileNumber, onComplete: onComplete)
        }
    }
    
    var fullMobileNumber: String {
        if let dialCode = countryCode?.dialCode {
            return dialCode+mobileNumber
        }
        
        return ""
    }
}


