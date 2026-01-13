//
//  AppProvider.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

public protocol AppProvider {
    @discardableResult func open(_ coordinates: Coordinates) async -> Bool
}
