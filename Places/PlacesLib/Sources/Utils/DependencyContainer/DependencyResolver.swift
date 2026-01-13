//
//  DependencyResolver.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

public protocol DependencyResolver {
    func resolve<Service>() -> Service
}
