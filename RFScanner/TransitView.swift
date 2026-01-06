//
//  TransitView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 06/12/2025.
//

import MapKit
import SwiftUI

struct TransitView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var searchText: String = ""
    @State private var selectedCity: String = "All"
    @State private var selectedDistrict: String = "All"
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
    )

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    let transitStops: [TransitStop] = [
        TransitStop(
            address: "1234 FAKE RD.",
            distance: "1.2 MILES",
            lastInspection: "02/27/2024",
            direction: "NE",
            coordinate: CLLocationCoordinate2D(latitude: 37.7849, longitude: -122.4094)
        ),
        TransitStop(
            address: "5678 MARKET ST.",
            distance: "0.8 MILES",
            lastInspection: "03/15/2024",
            direction: "SW",
            coordinate: CLLocationCoordinate2D(latitude: 37.7649, longitude: -122.4294)
        ),
        TransitStop(
            address: "910 MISSION BLVD.",
            distance: "2.1 MILES",
            lastInspection: "01/10/2024",
            direction: "NW",
            coordinate: CLLocationCoordinate2D(latitude: 37.7949, longitude: -122.4394)
        ),
        TransitStop(
            address: "2468 POWELL AVE.",
            distance: "1.5 MILES",
            lastInspection: "04/02/2024",
            direction: "SE",
            coordinate: CLLocationCoordinate2D(latitude: 37.7549, longitude: -122.4094)
        ),
        TransitStop(
            address: "1357 EMBARCADERO",
            distance: "3.0 MILES",
            lastInspection: "02/18/2024",
            direction: "E",
            coordinate: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.3894)
        ),
    ]

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.10, blue: 0.18),
                    Color(red: 0.04, green: 0.05, blue: 0.10),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 16) {
                    // Back button and title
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
                                )
                        }

                        Spacer()
                    }
                    .padding(.horizontal, 20)

                    // Title
                    Text("29 SUNSET")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, accentCyan.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)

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
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)

                    // Filters
                    HStack(spacing: 12) {
                        Text("FILTER:")
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))

                        FilterDropdown(label: "CITY", selection: $selectedCity, options: ["All", "SF", "Oakland", "Berkeley"])
                        FilterDropdown(label: "DISTRICT", selection: $selectedDistrict, options: ["All", "Mission", "Downtown", "Richmond"])

                        Spacer()
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 10)

                // Map
                Map(coordinateRegion: $region, annotationItems: transitStops) { stop in
                    MapAnnotation(coordinate: stop.coordinate) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 12, height: 12)
                            .overlay(
                                Circle()
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .shadow(color: Color.red.opacity(0.5), radius: 6)
                    }
                }
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // List of stops
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(transitStops) { stop in
                            NavigationLink(destination: TransitDetailView(stop: stop)) {
                                TransitStopCard(stop: stop, accentColor: accentCyan)
                            }
                            .buttonStyle(ScaleButtonStyle())
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Transit Stop Model
struct TransitStop: Identifiable {
    let id = UUID()
    let address: String
    let distance: String
    let lastInspection: String
    let direction: String
    let coordinate: CLLocationCoordinate2D
}

// MARK: - Transit Stop Card
struct TransitStopCard: View {
    let stop: TransitStop
    let accentColor: Color

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 8) {
                // Address
                HStack(spacing: 8) {
                    Text("ADDRESS:")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.5))
                    Text(stop.address)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }

                // Distance
                HStack(spacing: 8) {
                    Text("DISTANCE:")
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.5))
                    Text(stop.distance)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                }

                // Last Inspection
                HStack(spacing: 8) {
                    Text("LAST INSPECTION:")
                        .font(.system(size: 10, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.5))
                    Text(stop.lastInspection)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                }
            }

            Spacer()

            // Direction badge
            Text(stop.direction)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(accentColor)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(accentColor.opacity(0.15))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(accentColor.opacity(0.3), lineWidth: 1)
                        )
                )
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.08),
                            Color.white.opacity(0.04),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }
}

// MARK: - Filter Dropdown
struct FilterDropdown: View {
    let label: String
    @Binding var selection: String
    let options: [String]

    var body: some View {
        Menu {
            ForEach(options, id: \.self) { option in
                Button(action: { selection = option }) {
                    HStack {
                        Text(option)
                        if selection == option {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack(spacing: 6) {
                Text(label)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                Image(systemName: "chevron.down")
                    .font(.system(size: 10, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
            )
        }
    }
}

#Preview {
    TransitView()
}

