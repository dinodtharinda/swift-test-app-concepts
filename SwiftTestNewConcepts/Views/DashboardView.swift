//
//  DashboardView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = ItemViewModel()
    @State private var selectedTab: Tab = .home
    
    enum Tab: String, CaseIterable {
        case home = "Home"
        case analytics = "Analytics"
        
        var icon: String {
            switch self {
            case .home: return "house"
            case .analytics: return "chart.bar"
            }
        }
        
        var selectedIcon: String {
            switch self {
            case .home: return "house.fill"
            case .analytics: return "chart.bar.fill"
            }
        }
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Home Tab
            NavigationStack {
                HomeTabView()
                    .environmentObject(viewModel)
            }
            .tabItem {
                Image(systemName: selectedTab == .home ? Tab.home.selectedIcon : Tab.home.icon)
                Text(Tab.home.rawValue)
            }
            .tag(Tab.home)
            
            // Analytics Tab
            NavigationStack {
                AnalyticsTabView()
                    .environmentObject(viewModel)
            }
            .tabItem {
                Image(systemName: selectedTab == .analytics ? Tab.analytics.selectedIcon : Tab.analytics.icon)
                Text(Tab.analytics.rawValue)
            }
            .tag(Tab.analytics)
        }
        .tint(.accentColor)
    }
}

#Preview {
    DashboardView()
}
