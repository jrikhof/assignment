//
//  AddPointOfInterestRowView.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import PlacesDomain
import SwiftUI

struct AddPointOfInterestRowView: View {
    @State var showModal: Bool = false
    
    var body: some View {
        Button(action: {
            showModal.toggle()
        }) {
            HStack {
                Image(systemName: "plus.viewfinder")
                    .foregroundStyle(Color(.colorTeal), .gray)
                          .font(.system(size: 30.0))
                    .accessibility(hidden: true)
                
                VStack {
                    Text("Open a new location")
                        .foregroundStyle(Color(.label))
                        .font(.headline)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
                .padding(.horizontal, 8.0)
            }
            .padding(.horizontal, 16.0)
            .accessibilityHint(Text("Tap to enter a new location"))
        }
        .sheet(isPresented: $showModal) {
            AddPointOfInterestView()
        }
    }
}
