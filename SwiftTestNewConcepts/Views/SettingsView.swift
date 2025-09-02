//
//  SettingsView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var viewModel: ItemViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showingResetAlert = false
    
    var body: some View {
        List {
            appInfoSection
            statisticsSection
            conceptsSection
            actionsSection
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        .alert("Reset Data", isPresented: $showingResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                resetAllData()
            }
        } message: {
            Text("This will delete all items and reload sample data. This action cannot be undone.")
        }
    }
    
    // MARK: - Sections
    private var appInfoSection: some View {
        Section("App Information") {
            HStack {
                Image(systemName: "info.circle")
                    .foregroundColor(.accentColor)
                Text("Version")
                Spacer()
                Text("1.0.0")
                    .foregroundColor(.secondary)
            }
            
            HStack {
                Image(systemName: "hammer")
                    .foregroundColor(.accentColor)
                Text("Build")
                Spacer()
                Text("100")
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private var statisticsSection: some View {
        Section("Statistics") {
            HStack {
                Image(systemName: "list.bullet")
                    .foregroundColor(.accentColor)
                Text("Total Items")
                Spacer()
                Text("\(viewModel.items.count)")
                    .foregroundColor(.secondary)
            }
            
            ForEach(Item.Category.allCases, id: \.self) { category in
                HStack {
                    Image(systemName: category.icon)
                        .foregroundColor(.accentColor)
                    Text(category.rawValue)
                    Spacer()
                    Text("\(viewModel.getItemsCount(for: category))")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
    
    private var conceptsSection: some View {
        Section("Concepts Demonstrated") {
            SettingsRow(
                icon: "arrow.triangle.branch",
                title: "NavigationStack",
                description: "Modern navigation with type-safe routing"
            )
            
            SettingsRow(
                icon: "arrow.up.arrow.down",
                title: "Data Passing",
                description: "@EnvironmentObject, NavigationLink values, @Binding"
            )
            
            SettingsRow(
                icon: "doc.text",
                title: "MVVM Pattern",
                description: "Model-View-ViewModel architecture with @ObservableObject"
            )
            
            SettingsRow(
                icon: "magnifyingglass",
                title: "Search & Filter",
                description: "Searchable modifier with filtering logic"
            )
            
            SettingsRow(
                icon: "sparkles",
                title: "Animations",
                description: "withAnimation and smooth transitions"
            )
        }
    }
    
    private var actionsSection: some View {
        Section("Actions") {
            Button(action: refreshData) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                        .foregroundColor(.accentColor)
                    Text("Refresh Data")
                }
            }
            
            Button(action: { showingResetAlert = true }) {
                HStack {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                    Text("Reset All Data")
                        .foregroundColor(.red)
                }
            }
        }
    }
    
    private func refreshData() {
        viewModel.loadItems()
    }
    
    private func resetAllData() {
        viewModel.items.removeAll()
        viewModel.loadItems()
        viewModel.clearFilters()
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.accentColor)
                .frame(width: 20, alignment: .leading)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(nil)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    SettingsView()
        .environmentObject(ItemViewModel())
}
