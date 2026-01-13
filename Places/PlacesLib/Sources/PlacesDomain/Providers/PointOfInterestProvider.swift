//
//  PointOfInterestProvider.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

public protocol PointOfInterestProvider {
    func fetchPointsOfInterest() async throws(FetchPointsOfInterestError) -> PointsOfInterest
}
