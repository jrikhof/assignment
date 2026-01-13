//
//  DependencyContainerTests.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import Testing
import Utils

struct DependencyContainerTests {
    @Test("Resolve test")
    func testResolve() {
        let sut = DependencyContainer()
        sut.register(MockDataProvider.self) { _ in
            DataProvider()
        }
        
        let resolvedDataProvider: MockDataProvider = sut.resolve()
        #expect(resolvedDataProvider.text == "Hello, World!")
    }
}

extension DependencyContainerTests {
    private protocol MockDataProvider {
        var text: String { get }
    }
    
    private class DataProvider: MockDataProvider {
        let text: String = "Hello, World!"
    }
}
