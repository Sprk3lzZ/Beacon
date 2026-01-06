//
//  IncidentDetailView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 09/12/2025.
//

import SwiftUI
import MapKit

struct IncidentDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var incidentManager = IncidentManager.shared
    @State private var incident: Incident
    @State private var showEditSheet = false
    @State private var region: MKCoordinateRegion

    let accentRed = Color(red: 1.0, green: 0.3, blue: 0.3)
    let accentOrange = Color(red: 1.0, green: 0.6, blue: 0.2)

    init(incident: Incident) {
        _incident = State(initialValue: incident)
        _region = State(initialValue: MKCoordinateRegion(
            center: incident.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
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

            ScrollView {
                VStack(spacing: 20) {
                    // Header with back button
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

                        // Status badge
                        Text(incident.status.uppercased())
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .fill(incident.severity.color.opacity(0.3))
                                    .overlay(
                                        Capsule()
                                            .stroke(incident.severity.color, lineWidth: 1)
                                    )
                            )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)

                    // Incident Type Icon
                    ZStack {
                        Circle()
                            .fill(incident.severity.color.opacity(0.15))
                            .frame(width: 80, height: 80)
                            .overlay(
                                Circle()
                                    .stroke(incident.severity.color.opacity(0.3), lineWidth: 2)
                            )

                        Image(systemName: incident.type.icon)
                            .font(.system(size: 36, weight: .semibold))
                            .foregroundColor(incident.severity.color)
                    }
                    .shadow(color: incident.severity.color.opacity(0.3), radius: 20)

                    // Title
                    Text(incident.title)
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)

                    // Time and Severity
                    HStack(spacing: 20) {
                        HStack(spacing: 6) {
                            Image(systemName: "clock.fill")
                                .font(.system(size: 12))
                            Text(incident.timeAgo)
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                        }
                        .foregroundColor(.white.opacity(0.7))

                        Rectangle()
                            .fill(.white.opacity(0.3))
                            .frame(width: 1, height: 14)

                        HStack(spacing: 6) {
                            Circle()
                                .fill(incident.severity.color)
                                .frame(width: 8, height: 8)
                            Text(incident.severity.rawValue.capitalized)
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(incident.severity.color)
                        }
                    }

                    Divider()
                        .background(.white.opacity(0.1))
                        .padding(.horizontal, 20)

                    // Location Section
                    VStack(alignment: .leading, spacing: 12) {
                        Label {
                            Text("LOCATION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                        } icon: {
                            Image(systemName: "location.fill")
                                .font(.system(size: 12))
                                .foregroundColor(accentOrange)
                        }

                        Text(incident.location)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)

                        // Map
                        Map(coordinateRegion: $region, annotationItems: [incident]) { incident in
                            MapAnnotation(coordinate: incident.coordinate) {
                                ZStack {
                                    Circle()
                                        .fill(incident.severity.color.opacity(0.3))
                                        .frame(width: 40, height: 40)

                                    Circle()
                                        .fill(incident.severity.color)
                                        .frame(width: 20, height: 20)
                                        .shadow(color: incident.severity.color, radius: 8)
                                }
                            }
                        }
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(incident.severity.color.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)

                    // Description Section
                    VStack(alignment: .leading, spacing: 12) {
                        Label {
                            Text("DESCRIPTION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                        } icon: {
                            Image(systemName: "doc.text.fill")
                                .font(.system(size: 12))
                                .foregroundColor(accentOrange)
                        }

                        Text(incident.description)
                            .font(.system(size: 15, weight: .regular, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                            .lineSpacing(4)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white.opacity(0.05))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)

                    // Info Cards
                    HStack(spacing: 12) {
                        InfoCard(
                            icon: "person.fill",
                            label: "Reported By",
                            value: incident.reportedBy,
                            color: accentOrange
                        )

                        InfoCard(
                            icon: "tag.fill",
                            label: "Type",
                            value: incident.type.displayName,
                            color: accentRed
                        )
                    }
                    .padding(.horizontal, 20)

                    // Action Buttons
                    VStack(spacing: 12) {
                        Button(action: { showEditSheet = true }) {
                            HStack(spacing: 10) {
                                Image(systemName: "pencil.circle.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Edit Incident")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(
                                        LinearGradient(
                                            colors: [incident.severity.color, incident.severity.color.opacity(0.7)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                            )
                            .shadow(color: incident.severity.color.opacity(0.4), radius: 12, x: 0, y: 4)
                        }
                        .buttonStyle(ScaleButtonStyle())

                        Button(action: {
                            incidentManager.deleteIncident(incident)
                            dismiss()
                        }) {
                            HStack(spacing: 10) {
                                Image(systemName: "trash.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                Text("Delete Incident")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.red.opacity(0.1))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.red.opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showEditSheet) {
            EditIncidentSheet(incident: $incident, incidentManager: incidentManager)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: - Edit Incident Sheet
struct EditIncidentSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var incident: Incident
    @ObservedObject var incidentManager: IncidentManager
    
    @State private var title: String
    @State private var location: String
    @State private var description: String
    @State private var severity: IncidentSeverity
    @State private var type: IncidentType
    @State private var status: String
    
    let accentOrange = Color(red: 1.0, green: 0.6, blue: 0.2)
    
    let statusOptions = ["Active", "Under Review", "Resolved", "Closed"]
    
    init(incident: Binding<Incident>, incidentManager: IncidentManager) {
        _incident = incident
        self.incidentManager = incidentManager
        _title = State(initialValue: incident.wrappedValue.title)
        _location = State(initialValue: incident.wrappedValue.location)
        _description = State(initialValue: incident.wrappedValue.description)
        _severity = State(initialValue: incident.wrappedValue.severity)
        _type = State(initialValue: incident.wrappedValue.type)
        _status = State(initialValue: incident.wrappedValue.status)
    }
    
    private func saveChanges() {
        let updatedIncident = Incident(
            id: incident.id,
            title: title,
            location: location,
            description: description,
            time: incident.time,
            severity: severity,
            type: type,
            latitude: incident.latitude,
            longitude: incident.longitude,
            reportedBy: incident.reportedBy,
            status: status
        )
        
        incidentManager.updateIncident(updatedIncident)
        incident = updatedIncident
        dismiss()
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.08, green: 0.06, blue: 0.08)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Title
                        VStack(alignment: .leading, spacing: 10) {
                            Text("TITLE")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            TextField("", text: $title, prompt: Text("Incident title...").foregroundColor(.white.opacity(0.3)))
                                .font(.system(size: 15))
                                .foregroundColor(.white)
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white.opacity(0.08))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                        )
                                )
                        }
                        
                        // Location
                        VStack(alignment: .leading, spacing: 10) {
                            Text("LOCATION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            TextField("", text: $location, prompt: Text("Location...").foregroundColor(.white.opacity(0.3)))
                                .font(.system(size: 15))
                                .foregroundColor(.white)
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white.opacity(0.08))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                        )
                                )
                        }
                        
                        // Type
                        VStack(alignment: .leading, spacing: 10) {
                            Text("INCIDENT TYPE")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 10) {
                                ForEach(IncidentType.allCases, id: \.rawValue) { incidentType in
                                    Button(action: { type = incidentType }) {
                                        VStack(spacing: 6) {
                                            Image(systemName: incidentType.icon)
                                                .font(.system(size: 22))
                                            Text(incidentType.rawValue.capitalized)
                                                .font(.system(size: 10, weight: .semibold, design: .rounded))
                                        }
                                        .foregroundColor(type == incidentType ? .white : .white.opacity(0.5))
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 14)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(type == incidentType ? severity.color.opacity(0.3) : Color.white.opacity(0.05))
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 12)
                                                        .stroke(type == incidentType ? severity.color : Color.white.opacity(0.1), lineWidth: 1)
                                                )
                                        )
                                    }
                                    .buttonStyle(ScaleButtonStyle())
                                }
                            }
                        }
                        
                        // Severity
                        VStack(alignment: .leading, spacing: 10) {
                            Text("SEVERITY")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            HStack(spacing: 8) {
                                ForEach(IncidentSeverity.allCases, id: \.rawValue) { sev in
                                    Button(action: { severity = sev }) {
                                        Text(sev.rawValue.capitalized)
                                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                                            .foregroundColor(severity == sev ? .white : sev.color)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 10)
                                            .background(
                                                Capsule()
                                                    .fill(severity == sev ? sev.color : sev.color.opacity(0.15))
                                            )
                                    }
                                    .buttonStyle(ScaleButtonStyle())
                                }
                            }
                        }
                        
                        // Status
                        VStack(alignment: .leading, spacing: 10) {
                            Text("STATUS")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            HStack(spacing: 8) {
                                ForEach(statusOptions, id: \.self) { statusOption in
                                    Button(action: { status = statusOption }) {
                                        Text(statusOption)
                                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                                            .foregroundColor(status == statusOption ? .white : .white.opacity(0.6))
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 10)
                                            .background(
                                                Capsule()
                                                    .fill(status == statusOption ? accentOrange : Color.white.opacity(0.1))
                                            )
                                    }
                                    .buttonStyle(ScaleButtonStyle())
                                }
                            }
                        }
                        
                        // Description
                        VStack(alignment: .leading, spacing: 10) {
                            Text("DESCRIPTION")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))
                            
                            TextField("", text: $description, prompt: Text("Describe the incident...").foregroundColor(.white.opacity(0.3)), axis: .vertical)
                                .lineLimit(4...8)
                                .font(.system(size: 15))
                                .foregroundColor(.white)
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.white.opacity(0.08))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                        )
                                )
                        }
                        
                        // Save Button
                        Button(action: saveChanges) {
                            HStack(spacing: 10) {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Save Changes")
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(
                                        LinearGradient(
                                            colors: [severity.color, severity.color.opacity(0.7)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                            )
                            .shadow(color: severity.color.opacity(0.4), radius: 12, x: 0, y: 4)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        .disabled(title.isEmpty || location.isEmpty)
                        .opacity(title.isEmpty || location.isEmpty ? 0.5 : 1)
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Edit Incident")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(accentOrange)
                }
            }
        }
    }
}

// MARK: - Info Card
struct InfoCard: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundColor(color)

                Text(label.uppercased())
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundColor(.white.opacity(0.5))
            }

            Text(value)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
                .lineLimit(2)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

#Preview {
    IncidentDetailView(incident: Incident(
        title: "Suspicious Activity",
        location: "Market St & 5th",
        description: "A person was seen loitering around parked vehicles and attempting to look into car windows.",
        time: Date().addingTimeInterval(-600),
        severity: .high,
        type: .suspicious,
        latitude: 37.7849,
        longitude: -122.4094
    ))
}
