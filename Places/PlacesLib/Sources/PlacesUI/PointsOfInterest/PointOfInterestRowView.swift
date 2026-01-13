//
//  PointOfInterestRowView.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain
import SwiftUI

struct PointOfInterestRowView: View {
    let pointOfInterest: PointOfInterest
    
    var body: some View {
        Button(action: openPointOfInterest) {
            buttonContent
        }
    }
    
    @ViewBuilder var buttonContent: some View {
        HStack {
            Image("wikipedia-logo", bundle: .module)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 32.0)
                .accessibility(hidden: true)
            
            VStack {
                Text(pointOfInterest.name)
                    .foregroundStyle(Color(hex: "004D4D"))
                    .font(.headline)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
            .padding(.horizontal, 8.0)
        }
        .accessibilityHint(Text("Tap to open \(pointOfInterest.name) in the wikipedia app."))
        .padding(.horizontal, 16.0)
    }
    
    init(_ pointOfInterest: PointOfInterest) {
        self.pointOfInterest = pointOfInterest
    }
    
    private func openPointOfInterest() {
        Task {
            try await pointOfInterest.open()
        }
    }
}

#Preview {
    let poi = PointOfInterest(name: "Amsterdam", latitude: 52.1234, longitude: 53.00)
    PointOfInterestRowView(poi)
}
