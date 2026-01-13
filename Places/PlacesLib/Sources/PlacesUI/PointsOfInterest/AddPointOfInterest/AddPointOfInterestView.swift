//
//  AddPointOfInterestView.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import SwiftUI
import PlacesDomain
import CoreLocation

struct AddPointOfInterestView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name: String = ""
    @State private var latitudeText: String = ""
    @State private var longitudeText: String = ""
    @State private var showError: Bool = false
    @State private var errorMessage: String = ""
    
    @FocusState private var focusedField: Field?
    
    enum Field: Hashable {
        case name, latitude, longitude
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Form Fields
                    VStack(spacing: 16) {
                        // Name Field
                        InputField(
                            title: "Name",
                            placeholder: "Enter location name",
                            text: $name,
                            icon: "mappin.circle.fill",
                            keyboardType: .default
                        )
                        .focused($focusedField, equals: .name)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .latitude }
                        
                        // Latitude Field
                        InputField(
                            title: "Latitude",
                            placeholder: "-90.0 to 90.0",
                            text: $latitudeText,
                            icon: "arrow.up.arrow.down",
                            keyboardType: .numbersAndPunctuation
                        )
                        .focused($focusedField, equals: .latitude)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .longitude }
                        
                        // Longitude Field
                        InputField(
                            title: "Longitude",
                            placeholder: "-180.0 to 180.0",
                            text: $longitudeText,
                            icon: "arrow.left.arrow.right",
                            keyboardType: .numbersAndPunctuation
                        )
                        .focused($focusedField, equals: .longitude)
                        .submitLabel(.done)
                        .onSubmit { validateAndOpen() }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    VStack(spacing: 12) {
                        Button(action: validateAndOpen) {
                            HStack(spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                Text("Open Location")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(
                                LinearGradient(
                                    colors: [Color(hex: "00A5A5"), Color(hex: "007A7A")],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(16)
                        }
                        .disabled(!isFormValid)
                        .opacity(isFormValid ? 1 : 0.6)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    
                    Spacer(minLength: 40)
                }
            }
            .navigationTitle("Add Location")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color(hex: "004D4D"), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                Button(role: .close) {
                    dismiss()
                }
            }
            .alert("Invalid Input", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
            .onTapGesture {
                focusedField = nil
            }
        }
    }
    
    // MARK: - Computed Properties
    
    private var latitude: Double? {
        Double(latitudeText.replacingOccurrences(of: ",", with: "."))
    }
    
    private var longitude: Double? {
        Double(longitudeText.replacingOccurrences(of: ",", with: "."))
    }
    
    private var isValidCoordinate: Bool {
        guard let lat = latitude, let lng = longitude else { return false }
        return lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180
    }
    
    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && isValidCoordinate
    }
        
    // MARK: - Actions
    
    private func validateAndOpen() {
        focusedField = nil
        
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty else {
            errorMessage = "Please enter a name for this location."
            showError = true
            return
        }
        
        guard let lat = latitude else {
            errorMessage = "Please enter a valid latitude value."
            showError = true
            return
        }
        
        guard lat >= -90 && lat <= 90 else {
            errorMessage = "Latitude must be between -90 and 90 degrees."
            showError = true
            return
        }
        
        guard let lng = longitude else {
            errorMessage = "Please enter a valid longitude value."
            showError = true
            return
        }
        
        guard lng >= -180 && lng <= 180 else {
            errorMessage = "Longitude must be between -180 and 180 degrees."
            showError = true
            return
        }
        
        Task {
            await PointOfInterest(name: name, latitude: lat, longitude: lng)
                .open()
        }
    }
}

#Preview {
    AddPointOfInterestView()
}
