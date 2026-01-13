//
//  PointOfInterest+Open.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import Utils

extension PointOfInterest {
    public func open(dependencies: DependencyResolver = .standard) async {
        let provider: AppProvider = dependencies.resolve()
        await provider.open(coordinates)
    }
}
