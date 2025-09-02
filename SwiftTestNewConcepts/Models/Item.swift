//
//  Item.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import Foundation
import SwiftUI

// MARK: - Model
struct Item: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let category: Category
    let priority: Priority
    let createdDate: Date
    
    enum Category: String, CaseIterable {
        case work = "Work"
        case personal = "Personal"
        case learning = "Learning"
        case project = "Project"
        
        var icon: String {
            switch self {
            case .work: return "briefcase.fill"
            case .personal: return "person.fill"
            case .learning: return "book.fill"
            case .project: return "hammer.fill"
            }
        }
    }
    
    enum Priority: String, CaseIterable {
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        
        var color: Color {
            switch self {
            case .low: return .green
            case .medium: return .orange
            case .high: return .red
            }
        }
    }
}

// MARK: - Sample Data
extension Item {
    static let sampleItems: [Item] = [
        Item(
            title: "Learn SwiftUI Navigation",
            description: "Master NavigationStack and modern navigation patterns in SwiftUI. This includes understanding how to pass data between views and manage navigation state.",
            category: .learning,
            priority: .high,
            createdDate: Date().addingTimeInterval(-86400)
        ),
        Item(
            title: "Build MVVM Architecture",
            description: "Implement Model-View-ViewModel pattern for better code organization and testability in SwiftUI applications.",
            category: .project,
            priority: .high,
            createdDate: Date().addingTimeInterval(-172800)
        ),
        Item(
            title: "Complete Code Review",
            description: "Review the latest pull requests and provide feedback to team members on code quality and best practices.",
            category: .work,
            priority: .medium,
            createdDate: Date().addingTimeInterval(-259200)
        ),
        Item(
            title: "Update Personal Portfolio",
            description: "Add recent projects and update skills section on personal website and LinkedIn profile.",
            category: .personal,
            priority: .low,
            createdDate: Date().addingTimeInterval(-345600)
        ),
        Item(
            title: "Study Combine Framework",
            description: "Deep dive into Combine framework for reactive programming and data flow management in iOS apps.",
            category: .learning,
            priority: .medium,
            createdDate: Date().addingTimeInterval(-432000)
        )
    ]
}
