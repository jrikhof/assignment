//
//  PointsOfInterestView.swift
//  PlacesUI
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain
import SwiftUI

public struct PointsOfInterestView: View {
    @State var pointsOfInterest: PointsOfInterest = []
    
    public var body: some View {
        NavigationView {
            List {
                ForEach(pointsOfInterest) { poi in
                    PointOfInterestRowView(poi)
                }
                AddPointOfInterestRowView()
            }
            .onAppear(perform: loadPointsOfInterest)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color(hex: "004D4D"), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Locations")
                        .foregroundColor(.white)
                }
            }
        }
    }
    
    public init() {}
    
    func loadPointsOfInterest() {
        Task {
            do {
                pointsOfInterest = try await PointsOfInterest.fetchAll()
            } catch {
                // Handle FetchPointsOfInterestError, for example showing an alert
            }
        }
    }
}

#Preview {
    PointsOfInterestView()
}
