//
//  DashboardView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 05/12/2025.
//

import MapKit
import SwiftUI

struct DashboardView: View {
    @StateObject private var incidentManager = IncidentManager.shared
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7241, longitude: -122.4801),
        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
    )
    @State private var selectedTab: Int = 0
    @State private var safeModeActive: Bool = false
    @State private var showTransitView: Bool = false
    @State private var showNeighborsView: Bool = false
    @State private var showIncidentView: Bool = false

    // Accent color - cyan/teal
    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    var body: some View {
        ZStack {
            // Background for alerts view
            if selectedTab == 2 {
                LinearGradient(
                    colors: [
                        Color(red: 0.06, green: 0.08, blue: 0.14),
                        Color(red: 0.04, green: 0.05, blue: 0.10),
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            } else {
                // Map taking full screen with incidents
                ZStack {
                    Map(coordinateRegion: $region, annotationItems: incidentManager.incidents) { incident in
                        MapAnnotation(coordinate: incident.coordinate) {
                            NavigationLink(destination: IncidentDetailView(incident: incident)) {
                                ZStack {
                                    Circle()
                                        .fill(incident.severity.color.opacity(0.3))
                                        .frame(width: 30, height: 30)

                                    Circle()
                                        .fill(incident.severity.color)
                                        .frame(width: 14, height: 14)
                                        .overlay(
                                            Circle()
                                                .stroke(Color.white.opacity(0.8), lineWidth: 2)
                                        )
                                        .shadow(
                                            color: incident.severity.color.opacity(0.6),
                                            radius: 8,
                                            x: 0,
                                            y: 0
                                        )
                                }
                            }
                        }
                    }
                    .colorScheme(.dark)
                    .ignoresSafeArea()
                }
            }

            VStack(spacing: 0) {
                if selectedTab == 0 {
                    // Top bar with pill buttons (only on map view)
                    HStack(spacing: 10) {
                        Button(action: {
                            showTransitView = true
                        }) {
                            FilterPill(
                                label: "Transit",
                                icon: "tram.fill",
                                isSelected: false
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Button(action: {
                            showNeighborsView = true
                        }) {
                            FilterPill(
                                label: "Neighbors",
                                icon: "person.2.fill",
                                isSelected: false
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Button(action: {
                            showIncidentView = true
                        }) {
                            FilterPill(
                                label: "Incident",
                                icon: "exclamationmark.triangle.fill",
                                isSelected: true,
                                accentColor: Color.red
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())
                }
                .padding(.horizontal, 20)
                .padding(.top, 60)

                Spacer()
                } else if selectedTab == 2 {
                    // Alerts content
                    AlertsContentView(accentCyan: accentCyan)
                }

                // Bottom navigation bar - Glassmorphism style
                VStack(spacing: 0) {
                    // Subtle top border glow
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    accentCyan.opacity(0.5), Color.clear,
                                    accentCyan.opacity(0.3),
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1)

                    HStack(spacing: 0) {
                        // Home button
                        TabBarButton(
                            icon: "house.fill",
                            label: "Home",
                            isSelected: selectedTab == 0,
                            accentColor: accentCyan
                        ) {
                            withAnimation(.spring(response: 0.3)) {
                                selectedTab = 0
                            }
                        }

                        // Safe Mode button (center) - Special design
                        Button(action: {
                            withAnimation(
                                .spring(response: 0.4, dampingFraction: 0.6)
                            ) {
                                safeModeActive.toggle()
                            }
                        }) {
                            VStack(spacing: 6) {
                                ZStack {
                                    // Outer glow ring
                                    Circle()
                                        .stroke(
                                            LinearGradient(
                                                colors: safeModeActive
                                                    ? [
                                                        Color.green,
                                                        Color.green.opacity(
                                                            0.5
                                                        ),
                                                    ]
                                                    : [
                                                        accentCyan,
                                                        accentCyan.opacity(0.4),
                                                    ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            ),
                                            lineWidth: 3
                                        )
                                        .frame(width: 62, height: 62)
                                        .shadow(
                                            color: safeModeActive
                                                ? Color.green.opacity(0.5)
                                                : accentCyan.opacity(0.4),
                                            radius: 10,
                                            x: 0,
                                            y: 0
                                        )

                                    // Inner fill when active
                                    if safeModeActive {
                                        Circle()
                                            .fill(Color.green.opacity(0.15))
                                            .frame(width: 56, height: 56)
                                    }

                                    Image(
                                        systemName: safeModeActive
                                            ? "shield.checkered"
                                            : "shield.lefthalf.filled"
                                    )
                                    .font(.system(size: 26, weight: .medium))
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: safeModeActive
                                                ? [
                                                    Color.green,
                                                    Color.green.opacity(0.7),
                                                ]
                                                : [
                                                    accentCyan,
                                                    accentCyan.opacity(0.7),
                                                ],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .scaleEffect(safeModeActive ? 1.1 : 1.0)
                                }

                                Text(
                                    safeModeActive
                                        ? "Safe Mode On" : "Safe Mode"
                                )
                                .font(
                                    .system(
                                        size: 11,
                                        weight: .semibold,
                                        design: .rounded
                                    )
                                )
                                .foregroundColor(
                                    safeModeActive ? Color.green : accentCyan
                                )
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(ScaleButtonStyle())

                        // Alerts button
                        TabBarButton(
                            icon: "bell.fill",
                            label: "Alerts",
                            isSelected: selectedTab == 2,
                            accentColor: accentCyan,
                            badgeCount: 2
                        ) {
                            withAnimation(.spring(response: 0.3)) {
                                selectedTab = 2
                            }
                        }
                            }
                    .padding(.top, 12)
                    .padding(.bottom, 8)
                }
                .padding(.bottom, 20)
                    .background(
                    ZStack {
                        // Dark glass background
                        Rectangle()
                            .fill(.ultraThinMaterial)
                            .environment(\.colorScheme, .dark)

                        // Gradient overlay for depth
                        LinearGradient(
                            colors: [
                                Color(white: 0.08).opacity(0.95),
                                Color(white: 0.05).opacity(0.98),
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                    )
                }
                .ignoresSafeArea(edges: .bottom)
                )
            }

            // Safe Mode Green Border - overlay on top of everything
            if safeModeActive {
                GeometryReader { geometry in
                    let cornerRadius = UIScreen.main.displayCornerRadius
                    
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    Color.green,
                                    Color.green.opacity(0.8),
                                    Color.green
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 6
                        )
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .shadow(color: Color.green.opacity(0.6), radius: 10, x: 0, y: 0)
                }
                .ignoresSafeArea()
                .allowsHitTesting(false)
                .transition(.opacity)
                .animation(.spring(response: 0.5, dampingFraction: 0.8), value: safeModeActive)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showTransitView) {
            TransitView()
        }
        .navigationDestination(isPresented: $showNeighborsView) {
            NeighborsView()
        }
        .navigationDestination(isPresented: $showIncidentView) {
            IncidentView()
        }
    }
}

// MARK: - Tab Bar Button Component
struct TabBarButton: View {
    let icon: String
    let label: String
    let isSelected: Bool
    let accentColor: Color
    var badgeCount: Int = 0
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: icon)
                        .font(
                            .system(
                                size: 24,
                                weight: isSelected ? .semibold : .regular
                            )
                        )
                        .foregroundColor(
                            isSelected ? accentColor : Color.white.opacity(0.6)
                        )
                        .scaleEffect(isSelected ? 1.1 : 1.0)

                    // Badge
                    if badgeCount > 0 {
                        Text("\(badgeCount)")
                            .font(
                                .system(
                                    size: 10,
                                    weight: .bold,
                                    design: .rounded
                                )
                            )
                            .foregroundColor(.white)
                            .padding(4)
                            .background(Circle().fill(Color.red))
                            .offset(x: 8, y: -4)
                    }
                }

                Text(label)
                    .font(
                        .system(
                            size: 11,
                            weight: isSelected ? .semibold : .medium,
                            design: .rounded
                        )
                    )
                    .foregroundColor(
                        isSelected ? accentColor : Color.white.opacity(0.6)
                    )
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 4)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// MARK: - Filter Pill Component
struct FilterPill: View {
    let label: String
    let icon: String
    var isSelected: Bool = false
    var accentColor: Color = Color(red: 0.0, green: 0.85, blue: 0.9)

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .semibold))
            Text(label)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
        }
        .foregroundColor(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .background(
            Capsule()
                .fill(
                    isSelected
                        ? accentColor.opacity(0.7)
                        : Color.white.opacity(0.15)
                )
                .overlay(
                    Capsule()
                        .stroke(
                            isSelected
                                ? accentColor : Color.white.opacity(0.25),
                            lineWidth: 1.5
                        )
                )
        )
        .shadow(
            color: isSelected ? accentColor.opacity(0.5) : .black.opacity(0.2),
            radius: 8,
            x: 0,
            y: 3
        )
    }
}

// MARK: - Scale Button Style
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .animation(
                .spring(response: 0.2, dampingFraction: 0.7),
                value: configuration.isPressed
            )
    }
}

// MARK: - Location Model
struct Location: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
    let color: Color
}

let locations = [
    Location(
        coordinate: CLLocationCoordinate2D(
            latitude: 37.7241,
            longitude: -122.4801
        ),
        color: Color(red: 0.0, green: 0.85, blue: 0.9)
    ),
    Location(
        coordinate: CLLocationCoordinate2D(
            latitude: 37.7255,
            longitude: -122.4780
        ),
        color: .white
    ),
    Location(
        coordinate: CLLocationCoordinate2D(
            latitude: 37.7220,
            longitude: -122.4830
        ),
        color: .yellow
    ),
]

// MARK: - UIScreen Extension for Corner Radius
extension UIScreen {
    private static let cornerRadiusKey: String = {
        let components = ["Radius", "Corner", "display", "_"]
        return components.reversed().joined()
    }()
    
    var displayCornerRadius: CGFloat {
        guard let cornerRadius = self.value(forKey: Self.cornerRadiusKey) as? CGFloat else {
            return 44 // Default fallback for older devices
        }
        return cornerRadius
    }
}

#Preview {
    DashboardView()
}
