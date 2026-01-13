//
//  DependencyContainer+DependencyResolver.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

extension DependencyContainer: DependencyResolver {
    public func resolve<Service>() -> Service {
        resolve(Service.self)
    }
}

public extension DependencyResolver where Self == DependencyContainer {
    static var standard: DependencyResolver {
        DependencyContainer.shared
    }
}
