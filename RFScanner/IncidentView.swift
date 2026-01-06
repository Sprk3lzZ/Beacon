//
//  IncidentView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 06/12/2025.
//

import MapKit
import SwiftUI

struct IncidentView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var incidentManager = IncidentManager.shared
    @State private var selectedFilter: IncidentSeverity? = nil
    @State private var showReportSheet: Bool = false
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
    )

    let accentRed = Color(red: 1.0, green: 0.3, blue: 0.3)
    let accentOrange = Color(red: 1.0, green: 0.6, blue: 0.2)
    let accentYellow = Color(red: 1.0, green: 0.85, blue: 0.3)

    var filteredIncidents: [Incident] {
        if let filter = selectedFilter {
            return incidentManager.incidents.filter { $0.severity == filter }
        }
        return incidentManager.incidents
    }

    var body: some View {
        ZStack {
            // Dark background with red tint
            LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.08, blue: 0.10),
                    Color(red: 0.08, green: 0.06, blue: 0.08),
                    Color(red: 0.05, green: 0.03, blue: 0.05),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 16) {
                    // Back button and alert icon
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "arrow.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(
                                    Circle()
                                        .fill(Color.white.opacity(0.1))
                                )
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Spacer()

                        // Live indicator
                        HStack(spacing: 6) {
                            Circle()
                                .fill(accentRed)
                                .frame(width: 8, height: 8)
                                .shadow(color: accentRed, radius: 4)

                            Text("LIVE")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundColor(accentRed)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(accentRed.opacity(0.15))
                                .overlay(
                                    Capsule()
                                        .stroke(accentRed.opacity(0.3), lineWidth: 1)
                                )
                        )
                    }

                    // Title with glow
                    HStack(alignment: .bottom, spacing: 12) {
                        Text("INCIDENTS")
                            .font(.system(size: 36, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, accentRed.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        Spacer()

                        // Count badge
                        Text("\(incidentManager.incidents.count)")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(accentOrange)
                        + Text(" active")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                    }

                    // Stats bar
                    HStack(spacing: 12) {
                        StatBadge(
                            count: incidentManager.incidents.filter { $0.severity == .critical }.count,
                            label: "Critical",
                            color: accentRed
                        )
                        StatBadge(
                            count: incidentManager.incidents.filter { $0.severity == .high }.count,
                            label: "High",
                            color: accentOrange
                        )
                        StatBadge(
                            count: incidentManager.incidents.filter { $0.severity == .medium }.count,
                            label: "Medium",
                            color: accentYellow
                        )
                        StatBadge(
                            count: incidentManager.incidents.filter { $0.severity == .low }.count,
                            label: "Low",
                            color: Color.green
                        )
                    }

                    // Filter chips
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            FilterChip(label: "All", isSelected: selectedFilter == nil) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = nil
                                }
                            }
                            FilterChip(label: "Critical", color: accentRed, isSelected: selectedFilter == .critical) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = .critical
                                }
                            }
                            FilterChip(label: "High", color: accentOrange, isSelected: selectedFilter == .high) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = .high
                                }
                            }
                            FilterChip(label: "Medium", color: accentYellow, isSelected: selectedFilter == .medium) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = .medium
                                }
                            }
                            FilterChip(label: "Low", color: .green, isSelected: selectedFilter == .low) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = .low
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

                // Map with incidents
                ZStack(alignment: .bottomTrailing) {
                    Map(coordinateRegion: $region, annotationItems: filteredIncidents) { incident in
                        MapAnnotation(coordinate: incident.coordinate) {
                            NavigationLink(destination: IncidentDetailView(incident: incident)) {
                                IncidentMapMarker(severity: incident.severity)
                            }
                        }
                    }
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                LinearGradient(
                                    colors: [accentRed.opacity(0.3), Color.clear],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(color: accentRed.opacity(0.2), radius: 20, x: 0, y: 10)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // Incidents list
                ScrollView {
                    LazyVStack(spacing: 14) {
                        ForEach(filteredIncidents) { incident in
                            SwipeableIncidentCard(
                                incident: incident,
                                onDelete: {
                                    withAnimation {
                                        incidentManager.deleteIncident(incident)
                                    }
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 100)
                }
            }

            // Floating Report Button
            VStack {
                Spacer()
                
                Button(action: { showReportSheet = true }) {
                    HStack(spacing: 10) {
                        Image(systemName: "exclamationmark.bubble.fill")
                            .font(.system(size: 20, weight: .semibold))
                        Text("Report Incident")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [accentRed, accentOrange],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: accentRed.opacity(0.5), radius: 15, x: 0, y: 8)
                    )
                }
                .buttonStyle(ScaleButtonStyle())
                .padding(.bottom, 30)
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showReportSheet) {
            ReportIncidentSheet(incidentManager: incidentManager)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: - Swipeable Incident Card
struct SwipeableIncidentCard: View {
    let incident: Incident
    let onDelete: () -> Void

    @State private var offset: CGFloat = 0
    @State private var isSwiping = false
    @State private var navigateToDetail = false

    private let deleteThreshold: CGFloat = -100
    private let showDeleteThreshold: CGFloat = -60

    var body: some View {
        ZStack(alignment: .trailing) {
            // Delete button background - only visible when swiping
            if offset < -10 {
                HStack {
                    Spacer()
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            offset = -UIScreen.main.bounds.width
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            onDelete()
                        }
                    }) {
                        VStack(spacing: 6) {
                            Image(systemName: "trash.fill")
                                .font(.system(size: 22, weight: .semibold))
                            Text("Delete")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(.white)
                        .frame(width: 80, height: 80)
                    }
                }
                .frame(maxHeight: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.red)
                )
            }

            // Card content
            IncidentCard(incident: incident)
                .offset(x: offset)
                .gesture(
                    DragGesture(minimumDistance: 20)
                        .onChanged { gesture in
                            isSwiping = true
                            // Only allow left swipe with resistance
                            if gesture.translation.width < 0 {
                                offset = gesture.translation.width
                            } else if offset < 0 {
                                // Allow swiping back
                                offset = min(0, offset + gesture.translation.width)
                            }
                        }
                        .onEnded { gesture in
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                if offset < deleteThreshold {
                                    // Delete with slide out animation
                                    offset = -UIScreen.main.bounds.width
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                                        onDelete()
                                    }
                                } else if offset < showDeleteThreshold {
                                    // Show delete button
                                    offset = -90
                                } else {
                                    // Snap back
                                    offset = 0
                                }
                            }
                            isSwiping = false
                        }
                )
                .onTapGesture {
                    if offset < -10 {
                        // If swiped, reset
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            offset = 0
                        }
                    } else {
                        // Navigate to detail
                        navigateToDetail = true
                    }
                }
            
            // Hidden NavigationLink
            NavigationLink(destination: IncidentDetailView(incident: incident), isActive: $navigateToDetail) {
                EmptyView()
            }
            .hidden()
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - Incident Card
struct IncidentCard: View {
    let incident: Incident

    var body: some View {
        HStack(spacing: 14) {
            // Icon
            ZStack {
                Circle()
                    .fill(incident.severity.color.opacity(0.15))
                    .frame(width: 50, height: 50)

                Image(systemName: incident.type.icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(incident.severity.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                // Title
                Text(incident.title)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                // Location
                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.system(size: 10))
                    Text(incident.location)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                }
                .foregroundColor(.white.opacity(0.5))

                // Time
                Text(incident.timeAgo)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(incident.severity.color.opacity(0.8))
            }

            Spacer()

            // Severity indicator
            VStack(spacing: 4) {
                Circle()
                    .fill(incident.severity.color)
                    .frame(width: 12, height: 12)
                    .shadow(color: incident.severity.color.opacity(0.6), radius: 4)

                Text(incident.severity.rawValue.uppercased())
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .foregroundColor(incident.severity.color)
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.white.opacity(0.3))
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 0.10, green: 0.08, blue: 0.12))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.08),
                                    Color.white.opacity(0.02),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: [incident.severity.color.opacity(0.3), Color.clear],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
    }
}

// MARK: - Stat Badge
struct StatBadge: View {
    let count: Int
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            Text("\(count)")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(color)

            Text(label)
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(color.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

// MARK: - Filter Chip
struct FilterChip: View {
    let label: String
    var color: Color = .white
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(isSelected ? .white : color.opacity(0.7))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(isSelected ? color.opacity(0.3) : Color.white.opacity(0.05))
                        .overlay(
                            Capsule()
                                .stroke(isSelected ? color : Color.white.opacity(0.1), lineWidth: 1)
                        )
                )
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// MARK: - Map Marker
struct IncidentMapMarker: View {
    let severity: IncidentSeverity

    var body: some View {
        ZStack {
            Circle()
                .fill(severity.color.opacity(0.3))
                .frame(width: 30, height: 30)

            Circle()
                .fill(severity.color)
                .frame(width: 14, height: 14)
                .shadow(color: severity.color, radius: 6)
        }
    }
}

// MARK: - Report Sheet
struct ReportIncidentSheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var incidentManager: IncidentManager
    @State private var selectedType: IncidentType = .suspicious
    @State private var title: String = ""
    @State private var location: String = ""
    @State private var description: String = ""
    @State private var selectedSeverity: IncidentSeverity = .medium
    @State private var isGeocoding: Bool = false

    let accentRed = Color(red: 1.0, green: 0.3, blue: 0.3)

    private func submitIncident() {
        isGeocoding = true

        // Géocoder l'adresse pour obtenir les coordonnées
        let geocoder = CLGeocoder()
        geocoder.geocodeAddressString(location) { placemarks, error in
            var latitude: Double
            var longitude: Double

            if let placemark = placemarks?.first,
               let coordinate = placemark.location?.coordinate {
                // Utiliser les coordonnées géocodées
                latitude = coordinate.latitude
                longitude = coordinate.longitude
            } else {
                // Fallback: générer des coordonnées aléatoires autour de San Francisco
                latitude = 37.7749 + Double.random(in: -0.05...0.05)
                longitude = -122.4194 + Double.random(in: -0.05...0.05)
            }

            let newIncident = Incident(
                title: title,
                location: location,
                description: description,
                time: Date(),
                severity: selectedSeverity,
                type: selectedType,
                latitude: latitude,
                longitude: longitude
            )

            incidentManager.addIncident(newIncident)
            isGeocoding = false
            dismiss()
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.08, green: 0.06, blue: 0.08)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Type Selection
                        VStack(alignment: .leading, spacing: 12) {
                            Text("INCIDENT TYPE")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 12) {
                                ForEach([IncidentType.suspicious, .theft, .noise, .vandalism, .emergency, .infrastructure], id: \.rawValue) { type in
                                    IncidentTypeButton(
                                        type: type,
                                        isSelected: selectedType == type,
                                        severityColor: selectedSeverity.color
                                    ) {
                                        selectedType = type
                                    }
                                }
                            }
                        }

                        // Severity
                        VStack(alignment: .leading, spacing: 12) {
                            Text("SEVERITY")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                            HStack(spacing: 10) {
                                ForEach(IncidentSeverity.allCases, id: \.rawValue) { severity in
                                    Button(action: { selectedSeverity = severity }) {
                                        Text(severity.rawValue.capitalized)
                                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                                            .foregroundColor(selectedSeverity == severity ? .white : severity.color)
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 10)
                                            .background(
                                                Capsule()
                                                    .fill(selectedSeverity == severity ? severity.color : severity.color.opacity(0.15))
                                            )
                                    }
                                    .buttonStyle(ScaleButtonStyle())
                                }
                            }
                        }

                        // Title
                        VStack(alignment: .leading, spacing: 12) {
                            Text("TITLE")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                            TextField("", text: $title, prompt: Text("Brief title...").foregroundColor(.white.opacity(0.5)))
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
                        }

                        // Location
                        VStack(alignment: .leading, spacing: 12) {
                            Text("LOCATION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                            AddressSearchField(address: $location)
                        }

                        // Description
                        VStack(alignment: .leading, spacing: 12) {
                            Text("DESCRIPTION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                            TextField("", text: $description, prompt: Text("Describe what happened...").foregroundColor(.white.opacity(0.5)), axis: .vertical)
                                .lineLimit(4...6)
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
                        }

                        // Submit Button
                        Button(action: submitIncident) {
                            HStack(spacing: 10) {
                                if isGeocoding {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    Text("Locating...")
                                        .font(.system(size: 16, weight: .bold, design: .rounded))
                                } else {
                                    Image(systemName: "paperplane.fill")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Submit Report")
                                        .font(.system(size: 16, weight: .bold, design: .rounded))
                                }
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(
                                        LinearGradient(
                                            colors: [accentRed, accentRed.opacity(0.7)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                            )
                            .shadow(color: accentRed.opacity(0.4), radius: 12, x: 0, y: 4)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        .disabled(title.isEmpty || location.isEmpty || description.isEmpty || isGeocoding)
                        .opacity((title.isEmpty || location.isEmpty || description.isEmpty || isGeocoding) ? 0.5 : 1.0)
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Report Incident")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(accentRed)
                }
            }
        }
    }
}

// MARK: - Incident Type Button
struct IncidentTypeButton: View {
    let type: IncidentType
    let isSelected: Bool
    let severityColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: type.icon)
                    .font(.system(size: 24, weight: .medium))

                Text(type.rawValue.capitalized)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
            }
            .foregroundColor(isSelected ? .white : .white.opacity(0.5))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(isSelected ? severityColor.opacity(0.3) : Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(isSelected ? severityColor : Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

#Preview {
    IncidentView()
}



