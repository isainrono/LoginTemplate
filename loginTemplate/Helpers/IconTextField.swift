//
//  IconTextField.swift
//  RodMon
//
//  Created by Isain Rodriguez Noreña on 13/9/25.
//

import SwiftUI

/// Custom Icon TextField With Background
struct IconTextField: View {
    var hint: String
    var symbol:String
    var isPassword: Bool = false
    @Binding var value: String
    
    @FocusState private var isFocused: Bool // Foco para el teclado
    
    var body: some View {
        HStack(spacing: 10){
            Image(systemName: symbol)
                .font(.callout)
                .foregroundStyle(.gray)
                .frame(width: 30)
            Group{
                if isPassword {
                    SecureField(hint, text: $value)
                        .focused($isFocused)
                } else {
                    TextField(hint, text: $value)
                        .focused($isFocused)
                }
            }
            
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
        .clipShape(.capsule)
        .onTapGesture {
            isFocused = true
        }
        
    }
    

}
