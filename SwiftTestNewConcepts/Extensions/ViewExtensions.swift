//
//  ViewExtensions.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

// MARK: - View Extensions for Better Code Reusability
extension View {
    
    /// Applies a card style with shadow and rounded corners
    func cardStyle(
        cornerRadius: CGFloat = AppConstants.UI.cornerRadius,
        shadowRadius: CGFloat = 2
    ) -> some View {
        self
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .shadow(color: .black.opacity(0.1), radius: shadowRadius, x: 0, y: 1)
    }
    
    /// Applies standard padding
    func standardPadding() -> some View {
        self.padding(AppConstants.UI.cardPadding)
    }
    
    /// Applies section spacing
    func sectionSpacing() -> some View {
        self.padding(.vertical, AppConstants.UI.sectionSpacing)
    }
    
    /// Conditional view modifier
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
    
    /// Navigation bar hidden with animation
    func hideNavigationBar() -> some View {
        self.navigationBarHidden(true)
    }
}

// MARK: - Color Extensions
extension Color {
    static let cardBackground = Color(.systemBackground)
    static let groupedBackground = Color(.systemGroupedBackground)
    static let secondaryLabel = Color(.secondaryLabel)
}

// MARK: - String Extensions
extension String {
    /// Truncates string to specified length
    func truncated(to length: Int) -> String {
        if self.count <= length {
            return self
        }
        return String(self.prefix(length)) + "..."
    }
    
    /// Capitalizes first letter only
    var capitalizedFirst: String {
        guard !isEmpty else { return self }
        return prefix(1).capitalized + dropFirst().lowercased()
    }
}

// MARK: - Date Extensions
extension Date {
    /// Returns days since date
    var daysSince: Int {
        Calendar.current.dateComponents([.day], from: self, to: Date()).day ?? 0
    }
    
    /// Returns formatted relative date
    var relativeFormatted: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.dateTimeStyle = .named
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}

// MARK: - Array Extensions
extension Array where Element == Item {
    /// Filters items by category
    func filtered(by category: Item.Category?) -> [Item] {
        guard let category = category else { return self }
        return self.filter { $0.category == category }
    }
    
    /// Filters items by search text
    func filtered(by searchText: String) -> [Item] {
        guard !searchText.isEmpty else { return self }
        return self.filter { item in
            item.title.localizedCaseInsensitiveContains(searchText) ||
            item.description.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    /// Groups items by priority
    var groupedByPriority: [Item.Priority: [Item]] {
        Dictionary(grouping: self, by: { $0.priority })
    }
    
    /// Priority statistics
    var priorityStats: [Item.Priority: Int] {
        groupedByPriority.mapValues { $0.count }
    }
}
