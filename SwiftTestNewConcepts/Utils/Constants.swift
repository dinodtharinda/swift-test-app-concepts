//
//  Constants.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

// MARK: - App Constants
struct AppConstants {
    
    // MARK: - App Info
    struct AppInfo {
        static let version = "1.0.0"
        static let buildNumber = "100"
        static let name = "SwiftUI Concepts"
        static let tagline = "Learning modern iOS development"
    }
    
    // MARK: - User Info
    struct UserInfo {
        static let name = "Dinod Tharinda"
        static let role = "iOS Developer"
        static let bio = "Learning SwiftUI Concepts"
        static let initials = "DT"
        static let memberSince = "September 2025"
    }
    
    // MARK: - UI Constants
    struct UI {
        static let cornerRadius: CGFloat = 12
        static let cardPadding: CGFloat = 16
        static let sectionSpacing: CGFloat = 20
        static let iconSize: CGFloat = 24
        static let profileImageSize: CGFloat = 100
        static let chartBarWidth: CGFloat = 60
        static let animationDuration: Double = 0.5
    }
    
    // MARK: - Messages
    struct Messages {
        static let goodMorning = "Good Morning!"
        static let noItemsFound = "No items found"
        static let tryAdjustFilters = "Try adjusting your filters or add new items"
        static let loadingItems = "Loading items..."
        static let resetDataWarning = "This will delete all items and reload sample data. This action cannot be undone."
        static let dataInsights = "Data insights & trends"
    }
    
    // MARK: - System Images
    struct SystemImages {
        static let house = "house"
        static let houseFill = "house.fill"
        static let chartBar = "chart.bar"
        static let chartBarFill = "chart.bar.fill"
        static let personCircle = "person.circle"
        static let plusCircleFill = "plus.circle.fill"
        static let ellipsisCircle = "ellipsis.circle"
        static let tray = "tray"
        static let trash = "trash"
        static let arrowClockwise = "arrow.clockwise"
        static let chevronRight = "chevron.right"
    }
}
