//
//  ContentView.swift
//  Places
//
//  Created by Jeroen Rikhof on 12/01/2026.
//

import SwiftUI

struct LocationData: Decodable {
    let locations: Locations
}

struct Location: Decodable, Identifiable {
    let id: UUID = UUID()
    let name: String
    let latitude: Double
    let longitude: Double
    
    enum CodingKeys: String, CodingKey {
        case name
        case latitude = "lat"
        case longitude = "long"
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decodeIfPresent(String.self, forKey: .name) ?? ""
        self.latitude = try container.decode(Double.self, forKey: .latitude)
        self.longitude = try container.decode(Double.self, forKey: .longitude)
    }
}

typealias Locations = [Location]

struct ContentView: View {
    @State var locations: Locations = []
    
    var body: some View {
        List(locations) { location in
            Button(action: {
                openLocation(location)
            }) {
                Text(location.name)
            }
        }
        .onAppear(perform: loadLocations)
    }
    
    func loadLocations() {
        guard let url = URL(string: "https://raw.githubusercontent.com/abnamrocoesd/assignment-ios/main/locations.json") else {
            return // This should never happen
        }
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let locationData = try JSONDecoder().decode(LocationData.self, from: data)
                locations = locationData.locations
            } catch {
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func openLocation(_ location: Location) {
        guard let url = URL(string: "wikipedia://places?lat=\(location.latitude)&long=\(location.longitude)") else {
            return // This should never happen
        }
        UIApplication.shared.open(url)
    }
}

#Preview {
    ContentView()
}
