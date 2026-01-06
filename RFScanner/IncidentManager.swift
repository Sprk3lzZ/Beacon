//
//  IncidentManager.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 09/12/2025.
//

import Foundation
import MapKit
import SwiftUI
import Combine

// MARK: - Incident Model
enum IncidentSeverity: String, CaseIterable, Codable {
    case critical, high, medium, low

    var color: Color {
        switch self {
        case .critical: return Color(red: 1.0, green: 0.3, blue: 0.3)
        case .high: return Color(red: 1.0, green: 0.6, blue: 0.2)
        case .medium: return Color(red: 1.0, green: 0.85, blue: 0.3)
        case .low: return .green
        }
    }
}

enum IncidentType: String, CaseIterable, Codable {
    case suspicious, theft, noise, vandalism, emergency, infrastructure

    var icon: String {
        switch self {
        case .suspicious: return "eye.fill"
        case .theft: return "car.fill"
        case .noise: return "speaker.wave.3.fill"
        case .vandalism: return "paintbrush.fill"
        case .emergency: return "cross.fill"
        case .infrastructure: return "lightbulb.fill"
        }
    }

    var displayName: String {
        switch self {
        case .suspicious: return "Suspicious Activity"
        case .theft: return "Theft"
        case .noise: return "Noise Complaint"
        case .vandalism: return "Vandalism"
        case .emergency: return "Emergency"
        case .infrastructure: return "Infrastructure Issue"
        }
    }
}

struct Incident: Identifiable, Codable {
    let id: UUID
    let title: String
    let location: String
    let description: String
    let time: Date
    let severity: IncidentSeverity
    let type: IncidentType
    let latitude: Double
    let longitude: Double
    let reportedBy: String
    let status: String

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: time, relativeTo: Date())
    }

    init(id: UUID = UUID(), title: String, location: String, description: String, time: Date, severity: IncidentSeverity, type: IncidentType, latitude: Double, longitude: Double, reportedBy: String = "Anonymous", status: String = "Active") {
        self.id = id
        self.title = title
        self.location = location
        self.description = description
        self.time = time
        self.severity = severity
        self.type = type
        self.latitude = latitude
        self.longitude = longitude
        self.reportedBy = reportedBy
        self.status = status
    }
}

// MARK: - Incident Manager
class IncidentManager: ObservableObject {
    static let shared = IncidentManager()

    @Published var incidents: [Incident] = []

    private let savePath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("incidents.json")

    private init() {
        loadIncidents()
        // Si aucun incident n'existe, créer des données de démonstration
        if incidents.isEmpty {
            createSampleIncidents()
        }
    }

    func addIncident(_ incident: Incident) {
        incidents.insert(incident, at: 0)
        saveIncidents()
    }

    func deleteIncident(_ incident: Incident) {
        incidents.removeAll { $0.id == incident.id }
        saveIncidents()
    }

    func updateIncident(_ incident: Incident) {
        if let index = incidents.firstIndex(where: { $0.id == incident.id }) {
            incidents[index] = incident
            saveIncidents()
        }
    }

    private func saveIncidents() {
        do {
            let data = try JSONEncoder().encode(incidents)
            try data.write(to: savePath, options: [.atomic, .completeFileProtection])
        } catch {
            print("Failed to save incidents: \(error.localizedDescription)")
        }
    }

    private func loadIncidents() {
        do {
            let data = try Data(contentsOf: savePath)
            incidents = try JSONDecoder().decode([Incident].self, from: data)
        } catch {
            print("Failed to load incidents: \(error.localizedDescription)")
        }
    }

    private func createSampleIncidents() {
        let sampleIncidents = [
            Incident(
                title: "Suspicious Activity",
                location: "Market St & 5th",
                description: "A person was seen loitering around parked vehicles and attempting to look into car windows.",
                time: Date().addingTimeInterval(-600),
                severity: .high,
                type: .suspicious,
                latitude: 37.7849,
                longitude: -122.4094
            ),
            Incident(
                title: "Vehicle Break-in",
                location: "Parking Lot B",
                description: "Car window was smashed and items were stolen from inside the vehicle.",
                time: Date().addingTimeInterval(-1500),
                severity: .critical,
                type: .theft,
                latitude: 37.7749,
                longitude: -122.4194
            ),
            Incident(
                title: "Noise Complaint",
                location: "1234 Mission Blvd",
                description: "Loud music and noise disturbance reported late at night.",
                time: Date().addingTimeInterval(-3600),
                severity: .low,
                type: .noise,
                latitude: 37.7649,
                longitude: -122.4294
            ),
            Incident(
                title: "Vandalism Reported",
                location: "Transit Station C",
                description: "Graffiti found on transit station walls and benches.",
                time: Date().addingTimeInterval(-7200),
                severity: .medium,
                type: .vandalism,
                latitude: 37.7549,
                longitude: -122.4094
            ),
            Incident(
                title: "Medical Emergency",
                location: "Powell & Ellis",
                description: "Medical assistance required for person experiencing health issues.",
                time: Date().addingTimeInterval(-10800),
                severity: .critical,
                type: .emergency,
                latitude: 37.7900,
                longitude: -122.4050
            ),
            Incident(
                title: "Lighting Issue",
                location: "Alley near 8th St",
                description: "Street lights are not functioning, creating unsafe conditions at night.",
                time: Date().addingTimeInterval(-18000),
                severity: .low,
                type: .infrastructure,
                latitude: 37.7700,
                longitude: -122.4150
            ),
        ]

        incidents = sampleIncidents
        saveIncidents()
    }
}
