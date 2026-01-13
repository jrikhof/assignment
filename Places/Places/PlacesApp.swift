//
//  PlacesApp.swift
//  Places
//
//  Created by Jeroen Rikhof on 12/01/2026.
//

import PlacesUI
import SwiftUI
import Utils

@main
struct PlacesApp: App {
    init() {
        DependencyContainer
            .shared
            .setup()
    }
    
    var body: some Scene {
        WindowGroup {
            PointsOfInterestView()
                .privacyProtected()
                .preferredColorScheme(.light)
        }
    }
}
