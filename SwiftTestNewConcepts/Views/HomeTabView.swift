//
//  HomeTabView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct HomeTabView: View {
    @EnvironmentObject var viewModel: ItemViewModel
    @State private var navigationPath = NavigationPath()
    @State private var showingAddItem = false
    @State private var showingProfile = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom Navigation Bar
            customNavigationBar
            
            // Main Content
            VStack(spacing: 0) {
                // Header with stats
                headerSection
                
                // Categories filter
                categoriesSection
                
                // Items list
                itemsSection
            }
        }
        .navigationBarHidden(true)
        .searchable(text: $viewModel.searchText, prompt: "Search items...")
        .refreshable {
            viewModel.loadItems()
        }
        .navigationDestination(for: Item.self) { item in
            ItemDetailView(item: item)
                .environmentObject(viewModel)
        }
        .navigationDestination(for: String.self) { destination in
            switch destination {
            case "settings":
                SettingsView()
                    .environmentObject(viewModel)
            default:
                EmptyView()
            }
        }
        .sheet(isPresented: $showingAddItem) {
            AddItemView()
                .environmentObject(viewModel)
        }
        .sheet(isPresented: $showingProfile) {
            ProfileView()
                .environmentObject(viewModel)
        }
        .environmentObject(viewModel)
    }
    
    // MARK: - Custom Navigation Bar
    private var customNavigationBar: some View {
        HStack {
            // Profile Button
            Button(action: { showingProfile = true }) {
                Image(systemName: "person.circle")
                    .font(.title2)
                    .foregroundColor(.accentColor)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Good Morning!")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("SwiftUI Concepts")
                    .font(.title2)
                    .fontWeight(.bold)
            }
            
            Spacer()
            
            // Actions
            HStack(spacing: 16) {
                Button(action: { showingAddItem = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.accentColor)
                }
                
                Menu {
                    Button("Settings") {
                        navigationPath.append("settings")
                    }
                    Button("Clear Filters") {
                        viewModel.clearFilters()
                    }
                    Button("Refresh Data") {
                        viewModel.loadItems()
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.title2)
                        .foregroundColor(.accentColor)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .overlay(
            Rectangle()
                .frame(height: 0.5)
                .foregroundColor(Color(.systemGray4)),
            alignment: .bottom
        )
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Total Items")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(viewModel.items.count)")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                Spacer()
                
                ForEach(Item.Priority.allCases, id: \.self) { priority in
                    VStack(spacing: 4) {
                        Text(priority.rawValue)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("\(viewModel.priorityStats[priority] ?? 0)")
                            .font(.headline)
                            .foregroundColor(priority.color)
                    }
                }
            }
            .padding(.horizontal)
            
            Divider()
        }
        .background(Color(.systemBackground))
    }
    
    // MARK: - Categories Section
    private var categoriesSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Item.Category.allCases, id: \.self) { category in
                    CategoryChip(
                        category: category,
                        isSelected: viewModel.selectedCategory == category,
                        count: viewModel.getItemsCount(for: category)
                    ) {
                        viewModel.toggleCategory(category)
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 8)
    }
    
    // MARK: - Items Section
    private var itemsSection: some View {
        Group {
            if viewModel.isLoading {
                loadingView
            } else if viewModel.filteredItems.isEmpty {
                emptyView
            } else {
                itemsList
            }
        }
    }
    
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text("Loading items...")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var emptyView: some View {
        VStack(spacing: 16) {
            Image(systemName: "tray")
                .font(.system(size: 50))
                .foregroundColor(.secondary)
            Text("No items found")
                .font(.title2)
                .fontWeight(.medium)
            Text("Try adjusting your filters or add new items")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
    private var itemsList: some View {
        List {
            ForEach(viewModel.filteredItems) { item in
                NavigationLink(value: item) {
                    ItemRowView(item: item)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .onDelete(perform: deleteItems)
        }
        .listStyle(.plain)
    }
    
    private func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            let item = viewModel.filteredItems[index]
            viewModel.deleteItem(item)
        }
    }
}

#Preview {
    HomeTabView()
        .environmentObject(ItemViewModel())
}
