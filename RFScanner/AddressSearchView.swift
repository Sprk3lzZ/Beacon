//
//  AddressSearchView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 09/12/2025.
//

import SwiftUI
import MapKit
import Combine

class AddressSearchCompleter: NSObject, ObservableObject, MKLocalSearchCompleterDelegate {
    @Published var searchQuery = ""
    @Published var suggestions: [MKLocalSearchCompletion] = []

    private let completer: MKLocalSearchCompleter

    override init() {
        completer = MKLocalSearchCompleter()
        super.init()
        completer.delegate = self
        completer.resultTypes = .address
        // Limiter la recherche à la région de San Francisco
        completer.region = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
            span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
        )
    }

    func search(query: String) {
        searchQuery = query
        completer.queryFragment = query
    }

    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        suggestions = completer.results
    }

    func completer(_ completer: MKLocalSearchCompleter, didFailWithError error: Error) {
        print("Error in address search: \(error.localizedDescription)")
    }
}

struct AddressSearchField: View {
    @Binding var address: String
    @StateObject private var searchCompleter = AddressSearchCompleter()
    @State private var showSuggestions = false
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField("", text: $address, prompt: Text("Where did this happen?").foregroundColor(.white.opacity(0.5)))
                .font(.system(size: 15))
                .foregroundColor(.white)
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white.opacity(0.08))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                )
                .focused($isFocused)
                .onChange(of: address) { newValue in
                    if !newValue.isEmpty {
                        searchCompleter.search(query: newValue)
                        showSuggestions = true
                    } else {
                        showSuggestions = false
                    }
                }
                .onChange(of: isFocused) { focused in
                    if !focused {
                        // Delay pour permettre de cliquer sur les suggestions
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                            showSuggestions = false
                        }
                    } else if !address.isEmpty {
                        showSuggestions = true
                    }
                }

            // Liste des suggestions
            if showSuggestions && !searchCompleter.suggestions.isEmpty {
                VStack(spacing: 0) {
                    ForEach(searchCompleter.suggestions.prefix(5), id: \.self) { suggestion in
                        Button(action: {
                            address = suggestion.title + ", " + suggestion.subtitle
                            showSuggestions = false
                            isFocused = false
                        }) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(suggestion.title)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white)

                                Text(suggestion.subtitle)
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                        }

                        if suggestion != searchCompleter.suggestions.prefix(5).last {
                            Divider()
                                .background(Color.white.opacity(0.1))
                        }
                    }
                }
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color(red: 0.12, green: 0.12, blue: 0.12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )
                .padding(.top, 8)
                .transition(.opacity.combined(with: .move(edge: .top)))
                .zIndex(1)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()

        VStack {
            AddressSearchField(address: .constant(""))
                .padding()
        }
    }
}
