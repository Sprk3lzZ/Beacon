//
//  AlertsView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 06/12/2025.
//

import SwiftUI

struct AlertsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedFilter: AlertCategory = .all

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)
    let accentPurple = Color(red: 0.6, green: 0.4, blue: 1.0)

    let alerts: [AlertItem] = [
        AlertItem(
            title: "New Incident Reported",
            message: "A suspicious activity has been reported near your location on Market St.",
            time: "2 min ago",
            category: .incident,
            isRead: false
        ),
        AlertItem(
            title: "Safe Mode Activated",
            message: "Your safe mode has been activated. Emergency contacts have been notified.",
            time: "15 min ago",
            category: .safety,
            isRead: false
        ),
        AlertItem(
            title: "Route Update",
            message: "Your usual transit route 29 Sunset has delays due to construction.",
            time: "1 hour ago",
            category: .transit,
            isRead: true
        ),
        AlertItem(
            title: "Community Alert",
            message: "Neighborhood watch meeting scheduled for tomorrow at 6 PM.",
            time: "3 hours ago",
            category: .community,
            isRead: true
        ),
        AlertItem(
            title: "Inspection Reminder",
            message: "Site inspection for 1234 Fake Rd. is due in 2 days.",
            time: "5 hours ago",
            category: .reminder,
            isRead: true
        ),
        AlertItem(
            title: "Weather Warning",
            message: "Heavy rain expected tonight. Plan your transit accordingly.",
            time: "8 hours ago",
            category: .weather,
            isRead: true
        ),
        AlertItem(
            title: "New Neighbor Added",
            message: "John D. has been added to your neighbors list.",
            time: "1 day ago",
            category: .community,
            isRead: true
        ),
    ]

    var filteredAlerts: [AlertItem] {
        if selectedFilter == .all {
            return alerts
        }
        return alerts.filter { $0.category == selectedFilter }
    }

    var unreadCount: Int {
        alerts.filter { !$0.isRead }.count
    }

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.06, green: 0.08, blue: 0.14),
                    Color(red: 0.04, green: 0.05, blue: 0.10),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 16) {
                    // Back button and mark all read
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

                        if unreadCount > 0 {
                            Button(action: {}) {
                                Text("Mark all read")
                                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                                    .foregroundColor(accentCyan)
                            }
                        }
                    }

                    // Title with badge
                    HStack(alignment: .center, spacing: 12) {
                        Text("ALERTS")
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.white, accentCyan.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        if unreadCount > 0 {
                            Text("\(unreadCount) new")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(accentCyan)
                                )
                        }

                        Spacer()
                    }

                    // Filter tabs
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(AlertCategory.allCases, id: \.self) { category in
                                AlertFilterTab(
                                    category: category,
                                    isSelected: selectedFilter == category,
                                    accentColor: accentCyan
                                ) {
                                    withAnimation(.spring(response: 0.3)) {
                                        selectedFilter = category
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

                // Alerts list
                if filteredAlerts.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "bell.slash")
                            .font(.system(size: 50, weight: .light))
                            .foregroundColor(.white.opacity(0.3))

                        Text("No alerts")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredAlerts) { alert in
                                AlertCard(alert: alert, accentColor: accentCyan)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 30)
                    }
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Alert Model
enum AlertCategory: String, CaseIterable {
    case all = "All"
    case incident = "Incidents"
    case safety = "Safety"
    case transit = "Transit"
    case community = "Community"
    case reminder = "Reminders"
    case weather = "Weather"

    var icon: String {
        switch self {
        case .all: return "bell.fill"
        case .incident: return "exclamationmark.triangle.fill"
        case .safety: return "shield.fill"
        case .transit: return "tram.fill"
        case .community: return "person.2.fill"
        case .reminder: return "clock.fill"
        case .weather: return "cloud.rain.fill"
        }
    }

    var color: Color {
        switch self {
        case .all: return Color(red: 0.0, green: 0.85, blue: 0.9)
        case .incident: return .red
        case .safety: return .green
        case .transit: return .blue
        case .community: return .purple
        case .reminder: return .orange
        case .weather: return Color(red: 0.4, green: 0.7, blue: 1.0)
        }
    }
}

struct AlertItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let time: String
    let category: AlertCategory
    let isRead: Bool
}

// MARK: - Alert Card
struct AlertCard: View {
    let alert: AlertItem
    let accentColor: Color

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(alert.category.color.opacity(0.15))
                    .frame(width: 44, height: 44)

                Image(systemName: alert.category.icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(alert.category.color)
            }

            VStack(alignment: .leading, spacing: 6) {
                // Title row
                HStack {
                    Text(alert.title)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Spacer()

                    if !alert.isRead {
                        Circle()
                            .fill(accentColor)
                            .frame(width: 8, height: 8)
                    }
                }

                // Message
                Text(alert.message)
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(2)

                // Time
                Text(alert.time)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.4))
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    alert.isRead
                        ? Color.white.opacity(0.04)
                        : Color.white.opacity(0.08)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            alert.isRead
                                ? Color.white.opacity(0.05)
                                : accentColor.opacity(0.2),
                            lineWidth: 1
                        )
                )
        )
    }
}

// MARK: - Filter Tab
struct AlertFilterTab: View {
    let category: AlertCategory
    let isSelected: Bool
    let accentColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: category.icon)
                    .font(.system(size: 12, weight: .semibold))

                Text(category.rawValue)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .foregroundColor(isSelected ? .white : .white.opacity(0.5))
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(isSelected ? category.color.opacity(0.3) : Color.white.opacity(0.05))
                    .overlay(
                        Capsule()
                            .stroke(isSelected ? category.color : Color.clear, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// MARK: - Alerts Content View (for embedding in Dashboard)
struct AlertsContentView: View {
    @State private var selectedFilter: AlertCategory = .all
    let accentCyan: Color

    let alerts: [AlertItem] = [
        AlertItem(
            title: "New Incident Reported",
            message: "A suspicious activity has been reported near your location on Market St.",
            time: "2 min ago",
            category: .incident,
            isRead: false
        ),
        AlertItem(
            title: "Safe Mode Activated",
            message: "Your safe mode has been activated. Emergency contacts have been notified.",
            time: "15 min ago",
            category: .safety,
            isRead: false
        ),
        AlertItem(
            title: "Route Update",
            message: "Your usual transit route 29 Sunset has delays due to construction.",
            time: "1 hour ago",
            category: .transit,
            isRead: true
        ),
        AlertItem(
            title: "Community Alert",
            message: "Neighborhood watch meeting scheduled for tomorrow at 6 PM.",
            time: "3 hours ago",
            category: .community,
            isRead: true
        ),
        AlertItem(
            title: "Inspection Reminder",
            message: "Site inspection for 1234 Fake Rd. is due in 2 days.",
            time: "5 hours ago",
            category: .reminder,
            isRead: true
        ),
        AlertItem(
            title: "Weather Warning",
            message: "Heavy rain expected tonight. Plan your transit accordingly.",
            time: "8 hours ago",
            category: .weather,
            isRead: true
        ),
    ]

    var filteredAlerts: [AlertItem] {
        if selectedFilter == .all {
            return alerts
        }
        return alerts.filter { $0.category == selectedFilter }
    }

    var unreadCount: Int {
        alerts.filter { !$0.isRead }.count
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 16) {
                // Title with badge and mark all read
                HStack(alignment: .center) {
                    Text("ALERTS")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, accentCyan.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )

                    if unreadCount > 0 {
                        Text("\(unreadCount) new")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(
                                Capsule()
                                    .fill(accentCyan)
                            )
                    }

                    Spacer()

                    if unreadCount > 0 {
                        Button(action: {}) {
                            Text("Mark all read")
                                .font(.system(size: 12, weight: .semibold, design: .rounded))
                                .foregroundColor(accentCyan)
                        }
                    }
                }

                // Filter tabs
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(AlertCategory.allCases, id: \.self) { category in
                            AlertFilterTab(
                                category: category,
                                isSelected: selectedFilter == category,
                                accentColor: accentCyan
                            ) {
                                withAnimation(.spring(response: 0.3)) {
                                    selectedFilter = category
                                }
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)

            // Alerts list
            if filteredAlerts.isEmpty {
                Spacer()
                VStack(spacing: 16) {
                    Image(systemName: "bell.slash")
                        .font(.system(size: 50, weight: .light))
                        .foregroundColor(.white.opacity(0.3))

                    Text("No alerts")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.5))
                }
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredAlerts) { alert in
                            AlertCard(alert: alert, accentColor: accentCyan)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

#Preview {
    AlertsView()
}

