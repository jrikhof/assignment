//
//  PrivacyView.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 10/01/2026.
//

import SwiftUI

public struct PrivacyView: View {
    public var body: some View {
        ZStack {
            Rectangle()
                .fill(Color(.colorTeal))
                .ignoresSafeArea()
            
            Text("PRIVACY")
                .foregroundStyle(.white)
                .font(.system(size: 32, weight: .bold))
                .rotationEffect(.degrees(30))
        }
    }
}
