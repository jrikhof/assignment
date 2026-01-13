//
//  InputField.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import SwiftUI

struct InputField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let icon: String
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Label
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(Color(hex: "004D4D").opacity(0.8))
            
            // Text Field
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(Color(hex: "00B4B4"))
                    .frame(width: 24)
                    .accessibilityHidden(true)
                
                TextField("", text: $text, prompt: Text(placeholder).foregroundColor(Color(hex: "004D4D").opacity(0.6)))
                    .keyboardType(keyboardType)
                    .autocorrectionDisabled()
                    .foregroundColor(Color(hex: "004D4D"))
                    .tint(Color(hex: "00B4B4"))
                
                if !text.isEmpty {
                    Button(action: { text = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white.opacity(0.4))
                    }
                    .accessibilityHint(Text("Tap to clear the input"))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color.white.opacity(0.1))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(hex: "00B4B4").opacity(0.15), lineWidth: 1)
            )
        }
    }
}
