//
//  PointOfInterestService.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain
import Foundation

public struct PointOfInterestService: PointOfInterestProvider {
    private let apiClient: APIClient
    
    public init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    
    public func fetchPointsOfInterest() async throws(FetchPointsOfInterestError) -> PointsOfInterest {
        guard let url = URL(string: "https://raw.githubusercontent.com/abnamrocoesd/assignment-ios/main/locations.json") else {
            // This should never happen
            throw FetchPointsOfInterestError.badUrl
        }
        
        do {
            let data: PointsOfInterestData = try await apiClient.fetch(from: url)
            return data.locations
        } catch {
            // For simplicity all errors are handled as decoding errors
            throw FetchPointsOfInterestError.decodingError
        }
    }
}
