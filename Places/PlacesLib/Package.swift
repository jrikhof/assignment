// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "PlacesLib",
    platforms: [
        .iOS(.v26)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "PlacesUI",
            targets: ["PlacesUI"]
        ),
        .library(
            name: "PlacesDomain",
            targets: ["PlacesDomain"]
        ),
        .library(
            name: "PlacesData",
            targets: ["PlacesData"]
        ),
        .library(
            name: "Utils",
            targets: ["Utils"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "PlacesUI",
            dependencies: ["PlacesDomain"],
            resources: [Resource.process("Media.xcassets")]
        ),
        .target(
            name: "PlacesDomain",
            dependencies: ["Utils"]
        ),
        
        .target(
            name: "PlacesData",
            dependencies: ["PlacesDomain"]
        ),
        
        .target(
            name: "Utils"
        ),
        
        .testTarget(
            name: "PlacesUITests",
            dependencies: ["PlacesUI"]
        ),
        
        .testTarget(
            name: "PlacesDomainTests",
            dependencies: ["PlacesDomain"]
        ),
        
        .testTarget(
            name: "PlacesDataTests",
            dependencies: ["PlacesData"]
        ),
        
        .testTarget(
            name: "UtilsTests",
            dependencies: ["Utils"]
        ),
    ]
)
