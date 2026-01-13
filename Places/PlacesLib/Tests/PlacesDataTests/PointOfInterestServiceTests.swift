//
//  PointOfInterestServiceTests.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 10/01/2026.
//

import PlacesData
import PlacesDomain
import Foundation
import Testing

@Suite(.serialized) // Run test serially because MockURLProtocol uses singleton state
struct PointOfInterestServiceTests {
    let pointOfInterestService = PointOfInterestService(apiClient: APIClient(session: .mocked))
    
    @Test func testFetchPointsOfInterest() async throws {
        MockURLProtocol.error = nil
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: URL(string: "https://example.com/api/places")!,
                                           statusCode: 200,
                                           httpVersion: nil,
                                           headerFields: ["Content-Type": "application/json"])!
            return (response, Data.mockedResponse)
        }
        
        let pois = try await pointOfInterestService.fetchPointsOfInterest()
        #expect(pois.count == 4)
    }
    
    @Test func testFetchPointsOfInterestFailsOnNetworkConnectionLostError() async throws {
        MockURLProtocol.error = URLError(.networkConnectionLost)
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: URL(string: "https://example.com/api/places")!,
                                           statusCode: 200,
                                           httpVersion: nil,
                                           headerFields: ["Content-Type": "application/json"])!
            return (response, Data.mockedResponse)
        }
        
        do {
            _ = try await pointOfInterestService.fetchPointsOfInterest()
            Issue.record("No error was thrown")
        } catch  {
            #expect(error == .decodingError)
        }
    }
}

extension URLSession {
    static var mocked: URLSession {
        let configuration: URLSessionConfiguration = .ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        return URLSession(configuration: configuration)
    }
}

extension Data {
    static let mockedResponse: Data = {
        let response =
                    """
                      {
                        "locations": 
                        [
                          {
                            "name": "Amsterdam",
                            "lat": 52.3547498,
                            "long": 4.8339215
                          },
                          {
                            "name": "Mumbai",
                            "lat": 19.0823998,
                            "long": 72.8111468
                          },
                          {
                            "name": "Copenhagen",
                            "lat": 55.6713442,
                            "long": 12.523785
                          },
                          {
                            "lat": 40.4380638,
                            "long": -3.7495758
                          }
                        ]
                      }
                      """
        return response.data(using: .utf8)!
    }()
}
