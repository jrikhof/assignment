//
//  DependencyContainer.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

public final class DependencyContainer {
    nonisolated(unsafe) public static let shared = DependencyContainer()
    
    private var factories: [ObjectIdentifier: () -> Any] = [:]
    
    public init() {}
    
    @discardableResult
    public func register<Service>(_ type: Service.Type, factory: @escaping (DependencyResolver) -> Service) -> Self {
        let key = ObjectIdentifier(type)
        factories[key] = { factory(self) }
        return self
    }
    
    public func resolve<Service>(_ type: Service.Type) -> Service {
        let key = ObjectIdentifier(type)
        guard let factory = factories[key], let instance = factory() as? Service else {
            fatalError("No suitable implementation found for \(type). Please register an implementation using DependencyContainer.shared.register(_:factory:)")
        }
        return instance
    }
}
