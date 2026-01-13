//
//  PointOfInterestTests.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain
import Foundation
import Testing
import Utils

struct PointOfInterestTests {
    private let container = DependencyContainer()
    private let provider = MockPointOfInterestProvider()
    
    init() {
        container.register(PointOfInterestProvider.self, factory: { [provider] _ in
            provider
        })
    }
    
    @Test
    func testFetchPlaces() async throws {
        provider.fetchResult = .success(PointsOfInterest.mockedData)
        let places = try await PointsOfInterest.fetchAll(dependencies: container)
        #expect(places.count == 4)
    }
    
    @Test
    func testFetchPlacesWillThrowError() async throws {
        provider.fetchResult = .failure(FetchPointsOfInterestError.badUrl)
        
        do {
            _ = try await PointsOfInterest.fetchAll(dependencies: container)
            Issue.record( "Expected to throw, but it didn't" )
        } catch {
            #expect(error == .badUrl)
        }
    }
}

private extension PointOfInterestTests {
    private class MockPointOfInterestProvider: PointOfInterestProvider {
        var fetchResult: Result<PointsOfInterest, FetchPointsOfInterestError>
        
        init(_ pois: PointsOfInterest = PointsOfInterest()) {
            fetchResult = .success(pois)
        }
        
        func fetchPointsOfInterest() async throws(FetchPointsOfInterestError) -> PointsOfInterest {
            try fetchResult.get()
        }
    }
}

private extension PointsOfInterest {
    static let mockedData: PointsOfInterest = [
        PointOfInterest(name: "Amsterdam", latitude: 52.3547498, longitude: 4.8339215),
        PointOfInterest(name: "Mumbai", latitude: 19.0823998, longitude: 72.8111468),
        PointOfInterest(name: "Copenhagen", latitude: 55.6713442, longitude: 12.523785),
        PointOfInterest(name: "", latitude: 40.4380638, longitude: -3.7495758)
    ]
}
