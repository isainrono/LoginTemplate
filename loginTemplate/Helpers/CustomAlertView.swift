//
//  CustomAlertView.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 16/9/25.
//

import SwiftUI

struct CustomAlertView: View {
    let message: String
    let onDismiss: () -> Void
    
    var body: some View {
        VStack {
            
            Spacer()
            HStack(spacing: 15) {
                
                Image(systemName: "exclamationmark.bubble.circle.fill")
                    .font(.system(size: 30))
                    .foregroundColor(.yellow)
                    .padding(.horizontal, 5)
                
                Text(message)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding()
            }
            .frame(maxWidth: 390)
            .background(Color.black)
            .cornerRadius(20)
            .shadow(color: .white.opacity(0.3), radius: 5, x: 0, y: 1)
            .shadow(radius: 10)
            .padding(.horizontal,0)
            .onAppear {
                // Ocultar automáticamente tras 2 segundos
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    onDismiss()
                }
            }
        }
       
        .animation(.spring(), value: message)
    }
}

// MARK: - Preview
struct CustomAlertView_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
    }
    
    struct PreviewWrapper: View {
        @State private var showAlert: Bool = true
        
        var body: some View {
            ZStack {
                Color.gray.opacity(0.2).ignoresSafeArea()
                
                if showAlert {
                    CustomAlertView(message: "This is a test error message!") {
                        showAlert = false
                    }
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .animation(.spring(), value: showAlert)
        }
    }
}

