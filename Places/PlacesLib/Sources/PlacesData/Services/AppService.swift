//
//  AppService.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import Foundation
import PlacesDomain
import UIKit

@MainActor
public struct AppService: AppProvider {
    private let application: UIApplication
    
    public init(application: UIApplication = .shared) {
        self.application = application
    }
    
    @discardableResult
    public func open(_ coordinates: Coordinates) async -> Bool {
        guard let url = URL(string: "wikipedia://places?lat=\(coordinates.latitude)&long=\(coordinates.longitude)") else {
            return false // This should never happen
        }
        
        guard application.canOpenURL(url) else {
            // Wikipedia app is not installed
            return false
        }
        return await application.open(url)
    }
}
