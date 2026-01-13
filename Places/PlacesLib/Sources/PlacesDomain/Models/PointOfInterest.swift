//
//  PointOfInterest.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import Foundation

public typealias PointsOfInterest = [PointOfInterest]

public struct Coordinates: Sendable {
    public let latitude: Double
    public let longitude: Double
    
    public init(latitude: Double, longitude: Double) {
        self.latitude = latitude
        self.longitude = longitude
    }
}

public struct PointOfInterest: Identifiable, Sendable {
    public let id: UUID = UUID()
    public let name: String
    public let coordinates: Coordinates
    
    public init(name: String, coordinates: Coordinates) {
        self.name = name
        self.coordinates = coordinates
    }
    
    public init(name: String, latitude: Double, longitude: Double) {
        self.name = name
        self.coordinates = Coordinates(latitude: latitude, longitude: longitude)
    }
}
