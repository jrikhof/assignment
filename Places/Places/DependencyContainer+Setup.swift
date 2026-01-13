//
//  DependencyContainer+Setup.swift
//  Places
//
//  Created by Jeroen Rikhof on 12/01/2026.
//

import Foundation
import PlacesData
import PlacesDomain
import Utils

extension DependencyContainer {
    func setup() {
        register(APIClient.self, factory: { _ in
            APIClient(session: .shared)
        })
        .register(PointOfInterestProvider.self) { resolver in
            let apiClient: APIClient = resolver.resolve()
            return PointOfInterestService(apiClient: apiClient)
        }
        .register((any AppProvider).self) { resolver in
            AppService()
        }
    }
}
