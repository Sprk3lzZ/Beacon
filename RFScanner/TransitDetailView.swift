//
//  TransitDetailView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 06/12/2025.
//

import MapKit
import SwiftUI

struct TransitDetailView: View {
    @Environment(\.dismiss) private var dismiss
    let stop: TransitStop

    @State private var region: MKCoordinateRegion

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    init(stop: TransitStop) {
        self.stop = stop
        _region = State(initialValue: MKCoordinateRegion(
            center: stop.coordinate,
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
                        Text("SITE NAME")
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
                            // Address
                            HStack(spacing: 10) {
                                Text("ADDRESS:")
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(stop.address)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                            }

                            // Distance
                            HStack(spacing: 10) {
                                Text("DISTANCE:")
                                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(stop.distance)
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.85))
                            }

                            // Last Inspection
                            HStack(spacing: 10) {
                                Text("LAST INSPECTION:")
                                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(stop.lastInspection)
                                    .font(.system(size: 13, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.85))
                            }
                        }

                        Spacer()

                        // Direction badge
                        Text(stop.direction)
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
                    Map(coordinateRegion: $region, annotationItems: [stop]) { location in
                        MapAnnotation(coordinate: location.coordinate) {
                            VStack(spacing: 0) {
                                Image(systemName: "mappin.circle.fill")
                                    .font(.system(size: 30))
                                    .foregroundColor(.red)
                                    .background(
                                        Circle()
                                            .fill(.white)
                                            .frame(width: 20, height: 20)
                                    )
                                    .shadow(color: .red.opacity(0.5), radius: 6)
                            }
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

                        // Photo Grid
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
                        // Start Inspection Button
                        Button(action: {}) {
                            HStack(spacing: 10) {
                                Image(systemName: "clipboard.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Start Inspection")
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

                        // Get Directions Button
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

// MARK: - Photo Placeholder
struct PhotoPlaceholder: View {
    let index: Int
    let accentColor: Color

    var body: some View {
        ZStack {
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
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )

            VStack(spacing: 8) {
                Image(systemName: "photo")
                    .font(.system(size: 28, weight: .light))
                    .foregroundColor(.white.opacity(0.3))

                Text("Photo \(index + 1)")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.3))
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    TransitDetailView(stop: TransitStop(
        address: "1234 FAKE RD.",
        distance: "1.2 MILES",
        lastInspection: "02/27/2024",
        direction: "NE",
        coordinate: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
    ))
}




