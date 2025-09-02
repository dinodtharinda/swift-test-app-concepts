//
//  AnalyticsTabView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct AnalyticsTabView: View {
    @EnvironmentObject var viewModel: ItemViewModel
    @State private var selectedTimeframe: Timeframe = .week
    @State private var showingDetailView = false
    
    enum Timeframe: String, CaseIterable {
        case week = "Week"
        case month = "Month"
        case year = "Year"
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Custom Navigation Bar
                customNavigationBar
                
                // Overview Cards
                overviewSection
                
                // Charts Section
                chartsSection
                
                // Category Breakdown
                categoryBreakdownSection
                
                // Priority Analysis
                priorityAnalysisSection
                
                // Recent Activity
                recentActivitySection
            }
            .padding(.bottom, 100) // Space for tab bar
        }
        .navigationBarHidden(true)
        .background(Color(.systemGroupedBackground))
        .refreshable {
            viewModel.loadItems()
        }
    }
    
    // MARK: - Custom Navigation Bar
    private var customNavigationBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Analytics")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Data insights & trends")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Timeframe Picker
            Picker("Timeframe", selection: $selectedTimeframe) {
                ForEach(Timeframe.allCases, id: \.self) { timeframe in
                    Text(timeframe.rawValue).tag(timeframe)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 150)
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }
    
    // MARK: - Overview Section
    private var overviewSection: some View {
        LazyVGrid(columns: [
            GridItem(.flexible()),
            GridItem(.flexible())
        ], spacing: 16) {
            OverviewCard(
                title: "Total Items",
                value: "\(viewModel.items.count)",
                icon: "list.bullet",
                color: .blue
            )
            
            OverviewCard(
                title: "Categories",
                value: "\(Item.Category.allCases.count)",
                icon: "folder",
                color: .green
            )
            
            OverviewCard(
                title: "High Priority",
                value: "\(viewModel.priorityStats[.high] ?? 0)",
                icon: "exclamationmark.triangle",
                color: .red
            )
            
            OverviewCard(
                title: "Completed",
                value: "\(Int.random(in: 5...15))",
                icon: "checkmark.circle",
                color: .orange
            )
        }
        .padding(.horizontal)
    }
    
    // MARK: - Charts Section
    private var chartsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Priority Distribution")
                .font(.headline)
                .padding(.horizontal)
            
            // Priority Chart
            priorityChart
                .frame(height: 200)
                .padding()
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
        }
    }
    
    private var priorityChart: some View {
        // Custom Bar Chart using Rectangle views
        HStack(alignment: .bottom, spacing: 20) {
            ForEach(Item.Priority.allCases, id: \.self) { priority in
                VStack(spacing: 8) {
                    // Bar
                    Rectangle()
                        .fill(priority.color)
                        .frame(width: 60, height: CGFloat(viewModel.priorityStats[priority] ?? 0) * 20 + 10)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                        .animation(.easeInOut(duration: 0.5), value: viewModel.priorityStats[priority])
                    
                    // Label
                    VStack(spacing: 2) {
                        Text("\(viewModel.priorityStats[priority] ?? 0)")
                            .font(.caption)
                            .fontWeight(.semibold)
                        
                        Text(priority.rawValue)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    // MARK: - Category Breakdown
    private var categoryBreakdownSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Category Breakdown")
                .font(.headline)
                .padding(.horizontal)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(Item.Category.allCases, id: \.self) { category in
                    CategoryCard(
                        category: category,
                        count: viewModel.getItemsCount(for: category),
                        total: viewModel.items.count
                    )
                }
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - Priority Analysis
    private var priorityAnalysisSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Priority Analysis")
                .font(.headline)
                .padding(.horizontal)
            
            VStack(spacing: 12) {
                ForEach(Item.Priority.allCases, id: \.self) { priority in
                    PriorityRow(
                        priority: priority,
                        count: viewModel.priorityStats[priority] ?? 0,
                        total: viewModel.items.count
                    )
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)
        }
    }
    
    // MARK: - Recent Activity
    private var recentActivitySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Activity")
                .font(.headline)
                .padding(.horizontal)
            
            VStack(spacing: 8) {
                ForEach(viewModel.items.prefix(3)) { item in
                    ActivityRow(item: item)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)
        }
    }
}

// MARK: - Supporting Views

struct OverviewCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct CategoryCard: View {
    let category: Item.Category
    let count: Int
    let total: Int
    
    private var percentage: Double {
        total > 0 ? Double(count) / Double(total) * 100 : 0
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: category.icon)
                    .foregroundColor(.accentColor)
                Text(category.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
                Spacer()
            }
            
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
            
            Text(String(format: "%.1f%% of total", percentage))
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct PriorityRow: View {
    let priority: Item.Priority
    let count: Int
    let total: Int
    
    private var percentage: Double {
        total > 0 ? Double(count) / Double(total) : 0
    }
    
    var body: some View {
        HStack {
            Circle()
                .fill(priority.color)
                .frame(width: 12, height: 12)
            
            Text(priority.rawValue)
                .font(.subheadline)
                .fontWeight(.medium)
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(count)")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                Text(String(format: "%.1f%%", percentage * 100))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

struct ActivityRow: View {
    let item: Item
    
    var body: some View {
        HStack {
            Circle()
                .fill(item.priority.color)
                .frame(width: 8, height: 8)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(item.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(1)
                
                Text(item.createdDate, style: .relative)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: item.category.icon)
                .font(.caption)
                .foregroundColor(.accentColor)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    AnalyticsTabView()
        .environmentObject(ItemViewModel())
}
