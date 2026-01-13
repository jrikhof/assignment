//
//  PointsOfInterest+Decodable.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain

struct PointsOfInterestData: Decodable {
    let locations: PointsOfInterest
}

extension PointOfInterest: Decodable {
    enum CodingKeys: String, CodingKey {
        case name
        case latitude = "lat"
        case longitude = "long"
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let latitude = try container.decode(Double.self, forKey: .latitude)
        let longitude = try container.decode(Double.self, forKey: .longitude)
        let name = try container.decodeIfPresent(String.self, forKey: .name) ?? "\(latitude), \(longitude)"
        
        self.init(name: name, latitude: latitude, longitude: longitude)
    }
}
