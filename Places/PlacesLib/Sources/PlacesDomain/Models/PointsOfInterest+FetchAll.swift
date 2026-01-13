//
//  PointsOfInterest+FetchAll.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import Utils

extension PointsOfInterest where Element == PointOfInterest {
    public static func fetchAll(dependencies: DependencyResolver = .standard) async throws(FetchPointsOfInterestError) -> Self {
        let provider: PointOfInterestProvider = dependencies.resolve()
        return try await provider.fetchPointsOfInterest()
    }
}
