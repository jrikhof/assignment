//
//  PrivacyViewModifier.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 10/01/2026.
//

import SwiftUI

struct PrivacyViewModifier: ViewModifier {
    @Environment(\.scenePhase) var scenePhase
    
    var showPrivacy: Bool {
        scenePhase != .active
    }
    
    init() {}
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            PrivacyView()
                .opacity(showPrivacy ? 1.0 : 0.0)
        }
    }
}

public extension View {
    func privacyProtected() -> some View {
        modifier(PrivacyViewModifier())
    }
}
