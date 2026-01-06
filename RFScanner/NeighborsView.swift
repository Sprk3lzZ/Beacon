//
//  NeighborsView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 06/12/2025.
//

import MapKit
import SwiftUI

struct NeighborsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var searchText: String = ""
    @State private var selectedCity: String = "All"
    @State private var selectedDistrict: String = "All"

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    let neighbors: [Neighbor] = [
        Neighbor(
            address: "1234 FAKE RD.",
            distance: "1.2 MILES",
            lastInspection: "02/27/2024",
            direction: "NE",
            coordinate: CLLocationCoordinate2D(latitude: 37.7849, longitude: -122.4094)
        ),
        Neighbor(
            address: "5678 MARKET ST.",
            distance: "0.8 MILES",
            lastInspection: "03/15/2024",
            direction: "SW",
            coordinate: CLLocationCoordinate2D(latitude: 37.7649, longitude: -122.4294)
        ),
        Neighbor(
            address: "910 MISSION BLVD.",
            distance: "2.1 MILES",
            lastInspection: "01/10/2024",
            direction: "NW",
            coordinate: CLLocationCoordinate2D(latitude: 37.7949, longitude: -122.4394)
        ),
        Neighbor(
            address: "2468 POWELL AVE.",
            distance: "1.5 MILES",
            lastInspection: "04/02/2024",
            direction: "SE",
            coordinate: CLLocationCoordinate2D(latitude: 37.7549, longitude: -122.4094)
        ),
        Neighbor(
            address: "1357 EMBARCADERO",
            distance: "3.0 MILES",
            lastInspection: "02/18/2024",
            direction: "E",
            coordinate: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.3894)
        ),
        Neighbor(
            address: "789 VALENCIA ST.",
            distance: "0.5 MILES",
            lastInspection: "05/01/2024",
            direction: "N",
            coordinate: CLLocationCoordinate2D(latitude: 37.7600, longitude: -122.4200)
        ),
        Neighbor(
            address: "456 HAIGHT ST.",
            distance: "1.8 MILES",
            lastInspection: "03/22/2024",
            direction: "W",
            coordinate: CLLocationCoordinate2D(latitude: 37.7700, longitude: -122.4300)
        ),
        Neighbor(
            address: "321 CASTRO ST.",
            distance: "2.5 MILES",
            lastInspection: "04/15/2024",
            direction: "S",
            coordinate: CLLocationCoordinate2D(latitude: 37.7620, longitude: -122.4350)
        ),
    ]

    var filteredNeighbors: [Neighbor] {
        if searchText.isEmpty {
            return neighbors
        }
        return neighbors.filter { $0.address.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.10, blue: 0.18),
                    Color(red: 0.10, green: 0.08, blue: 0.14),
                    Color(red: 0.04, green: 0.05, blue: 0.10),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 16) {
                    // Back button
                    HStack {
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "arrow.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(
                                    Circle()
                                        .fill(Color.white.opacity(0.1))
                                        .overlay(
                                            Circle()
                                                .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                        )
                                )
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Spacer()
                    }

                    // Title
                    Text("NEIGHBORS")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, accentCyan.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // Search bar
                    HStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white.opacity(0.5))
                            .font(.system(size: 16))

                        TextField("", text: $searchText, prompt: Text("Search...").foregroundColor(.white.opacity(0.5)))
                            .foregroundColor(.white)
                            .font(.system(size: 15))

                        if !searchText.isEmpty {
                            Button(action: { searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.white.opacity(0.5))
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color.white.opacity(0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(accentCyan.opacity(0.3), lineWidth: 1)
                            )
                    )

                    // Filters
                    HStack(spacing: 12) {
                        Text("FILTER:")
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))

                        FilterDropdown(label: "CITY", selection: $selectedCity, options: ["All", "SF", "Oakland", "Berkeley"])
                        FilterDropdown(label: "DISTRICT", selection: $selectedDistrict, options: ["All", "Mission", "Downtown", "Richmond"])

                        Spacer()
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

                // List of neighbors
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredNeighbors) { neighbor in
                            NavigationLink(destination: NeighborDetailView(neighbor: neighbor)) {
                                NeighborCard(neighbor: neighbor, accentColor: accentCyan)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Neighbor Model
struct Neighbor: Identifiable {
    let id = UUID()
    let address: String
    let distance: String
    let lastInspection: String
    let direction: String
    let coordinate: CLLocationCoordinate2D
}

// MARK: - Neighbor Card
struct NeighborCard: View {
    let neighbor: Neighbor
    let accentColor: Color

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 6) {
                // Address
                HStack(spacing: 8) {
                    Text("ADDRESS:")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.white.opacity(0.45))
                    Text(neighbor.address)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }

                // Distance
                HStack(spacing: 8) {
                    Text("DISTANCE:")
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.45))
                    Text(neighbor.distance)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.75))
                }

                // Last Inspection
                HStack(spacing: 8) {
                    Text("LAST INSPECTION:")
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.45))
                    Text(neighbor.lastInspection)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.75))
                }
            }

            Spacer()

            // Direction badge
            Text(neighbor.direction)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(accentColor)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.08),
                            Color.white.opacity(0.03),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
}

// MARK: - Neighbor Detail View
struct NeighborDetailView: View {
    @Environment(\.dismiss) private var dismiss
    let neighbor: Neighbor

    @State private var region: MKCoordinateRegion

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    init(neighbor: Neighbor) {
        self.neighbor = neighbor
        _region = State(initialValue: MKCoordinateRegion(
            center: neighbor.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
        ))
    }

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.10, blue: 0.18),
                    Color(red: 0.12, green: 0.08, blue: 0.15),
                    Color(red: 0.04, green: 0.05, blue: 0.10),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 16) {
                        // Back button
                        HStack {
                            Button(action: {
                                dismiss()
                            }) {
                                Image(systemName: "arrow.left")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(12)
                                    .background(
                                        Circle()
                                            .fill(Color.white.opacity(0.1))
                                            .overlay(
                                                Circle()
                                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                            )
                                    )
                            }
                            .buttonStyle(ScaleButtonStyle())

                            Spacer()
                        }

                        // Title
                        Text("NEIGHBOR")
                            .font(.system(size: 38, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, accentCyan.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)

                    // Info Card
                    HStack(spacing: 0) {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 10) {
                                Text("ADDRESS:")
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(neighbor.address)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                            }

                            HStack(spacing: 10) {
                                Text("DISTANCE:")
                                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(neighbor.distance)
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.85))
                            }

                            HStack(spacing: 10) {
                                Text("LAST INSPECTION:")
                                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(neighbor.lastInspection)
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.85))
                            }
                        }

                        Spacer()

                        Text(neighbor.direction)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(accentCyan)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(accentCyan.opacity(0.15))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(accentCyan.opacity(0.4), lineWidth: 1.5)
                                    )
                            )
                            .shadow(color: accentCyan.opacity(0.3), radius: 8, x: 0, y: 2)
                    }
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05),
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 18)
                                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)

                    // Map
                    Map(coordinateRegion: $region, annotationItems: [neighbor]) { location in
                        MapAnnotation(coordinate: location.coordinate) {
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 30))
                                .foregroundColor(accentCyan)
                                .background(
                                    Circle()
                                        .fill(.white)
                                        .frame(width: 20, height: 20)
                                )
                                .shadow(color: accentCyan.opacity(0.5), radius: 6)
                        }
                    }
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.white.opacity(0.12), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.3), radius: 15, x: 0, y: 5)
                    .padding(.horizontal, 20)

                    // Site Photos Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("SITE PHOTOS:")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                            .padding(.horizontal, 20)

                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 14),
                            GridItem(.flexible(), spacing: 14)
                        ], spacing: 14) {
                            ForEach(0..<4) { index in
                                PhotoPlaceholder(index: index, accentColor: accentCyan)
                            }
                        }
                        .padding(.horizontal, 20)
                    }

                    // Action Buttons
                    VStack(spacing: 12) {
                        Button(action: {}) {
                            HStack(spacing: 10) {
                                Image(systemName: "person.crop.circle.badge.checkmark")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Contact Neighbor")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(
                                        LinearGradient(
                                            colors: [accentCyan, accentCyan.opacity(0.7)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                            )
                            .shadow(color: accentCyan.opacity(0.4), radius: 12, x: 0, y: 4)
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Button(action: {}) {
                            HStack(spacing: 10) {
                                Image(systemName: "location.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Get Directions")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(accentCyan)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.white.opacity(0.05))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(accentCyan.opacity(0.5), lineWidth: 1.5)
                                    )
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    .padding(.bottom, 40)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        NeighborsView()
    }
}

