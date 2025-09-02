//
//  HomeView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = ItemViewModel()
    @State private var navigationPath = NavigationPath()
    @State private var showingAddItem = false
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(spacing: 0) {
                // Header with stats
                headerSection
                
                // Categories filter
                categoriesSection
                
                // Items list
                itemsSection
            }
            .navigationTitle("SwiftUI Concepts")
            .navigationBarTitleDisplayMode(.large)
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
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button("Add Item") {
                            showingAddItem = true
                        }
                        Button("Settings") {
                            navigationPath.append("settings")
                        }
                        Button("Clear Filters") {
                            viewModel.clearFilters()
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
        }
        .environmentObject(viewModel)
        .sheet(isPresented: $showingAddItem) {
            AddItemView()
                .environmentObject(viewModel)
        }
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

// MARK: - Category Chip
struct CategoryChip: View {
    let category: Item.Category
    let isSelected: Bool
    let count: Int
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: category.icon)
                    .font(.caption)
                Text(category.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
                Text("(\(count))")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? Color.accentColor : Color(.systemGray6))
            )
            .foregroundColor(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HomeView()
}
