# Beacon SF

**🏆 First Place Winner of the San Francisco State University iOS Application Contest**

Beacon SF is a community safety and prevention iOS application designed to enhance security and connectivity for San Francisco residents. The app enables users to report incidents, track transit information, connect with neighbors, and stay informed about safety alerts in their neighborhood.

## 📱 Main Features

### 🗺️ Interactive Dashboard
- **Real-time Map** : Visualize reported incidents in your area with color-coded severity levels
- **Intuitive Navigation** : Modern user interface with sleek dark design
- **Quick Filters** : Fast access to Transit, Neighbors, and Incidents sections

### 🚨 Incident Reporting System
- **Real-time Reporting** : Report security incidents (suspicious activity, theft, vandalism, emergencies, etc.)
- **Severity Levels** : Automatic incident classification (critical, high, medium, low)
- **Complete Details** : Each incident includes location, description, time, and type
- **History** : View all incidents reported in your area

### 🚌 Transit Information
- **29 Sunset Line** : Track transit stops with distances and directions
- **Interactive Mapping** : Visualize stops on an interactive map
- **Inspection Details** : Access last inspection dates for each stop
- **Search & Filters** : Search by city and district

### 👥 Neighbors Directory
- **Community Network** : Manage your neighbors list with addresses and distances
- **Detailed Information** : View inspections and coordinates for each neighbor
- **Quick Actions** : Contact your neighbors or get directions directly from the app
- **Geolocation** : Visualize your neighbors' locations on a map

### 🔔 Alerts Center
- **Real-time Alerts** : Receive notifications for incidents, safety, transit, and community alerts
- **Multiple Categories** :
  - 🚨 Incidents
  - 🛡️ Safety
  - 🚌 Transit
  - 👥 Community
  - ⏰ Reminders
  - 🌧️ Weather
- **Custom Filters** : Filter alerts by category
- **Read Status** : Mark alerts as read for easy tracking

### 🛡️ Safe Mode
- **One-Click Activation** : Quickly activate safe mode from the dashboard
- **Visual Indicator** : Animated green border around the screen when mode is active
- **iOS Widget** : Quick access to safe mode from the home screen
- **Emergency Notifications** : Automatic alert to your emergency contacts

### 🔐 Secure Authentication
- **Secure Login** : Authentication system with email and password
- **Social Sign-in** : Support for Apple Sign In and Google Sign In
- **Account Recovery** : Password reset option

## 🎨 Design

Beacon SF features a modern and elegant user interface with:
- **Dark Design** : Interface optimized for low-light conditions
- **Cyan/Teal Color Palette** : Distinctive accent color for strong visual identity
- **Smooth Animations** : Polished transitions and animations for a premium user experience
- **Glassmorphism** : Frosted glass effects for modern aesthetics
- **Clear Typography** : Careful visual hierarchy for optimal readability

## 🛠️ Technologies Used

- **SwiftUI** : Apple's modern user interface framework
- **MapKit** : Maps and geolocation integration
- **WidgetKit** : iOS widgets for safe mode
- **Combine** : Reactive data management
- **Core Data / FileManager** : Local data persistence
- **NavigationStack** : Modern iOS 16+ navigation

## 📋 Prerequisites

- iOS 16.0 or higher
- Xcode 15.0 or higher
- Swift 5.9 or higher

## 🚀 Installation

1. Clone the repository:
```bash
git clone [REPO_URL]
cd Beacon
```

2. Open the project in Xcode:
```bash
open RFScanner.xcodeproj
```

3. Select your iOS device or simulator

4. Build and run the application (⌘R)

## 📱 Project Structure

```
Beacon/
├── RFScanner/                    # Main application
│   ├── RFScannerApp.swift       # Application entry point
│   ├── LoginView.swift          # Login screen
│   ├── DashboardView.swift      # Main dashboard
│   ├── IncidentManager.swift    # Incident management
│   ├── IncidentView.swift       # Incident reporting
│   ├── IncidentDetailView.swift # Incident details
│   ├── TransitView.swift        # Transit lines view
│   ├── TransitDetailView.swift  # Stop details
│   ├── NeighborsView.swift      # Neighbors directory
│   ├── AlertsView.swift         # Alerts center
│   └── AddressSearchView.swift  # Address search
│
└── SafeModeWidget/              # Widget extension
    ├── SafeModeWidget.swift     # Main widget
    └── SafeModeWidgetControl.swift # Widget control
```

## 🏆 Awards

**First Place in the San Francisco State University iOS Application Contest**

Beacon SF was recognized for its innovation, polished design, and positive impact on community safety.

## 👤 Author

**Yanis Zeghiche**

Created on 12/05/2025

## 🙏 Acknowledgments

Thanks to San Francisco State University for organizing this contest and for recognizing the importance of technology in service of community safety.

---

**Stay safe, stay connected** 🔔✨
