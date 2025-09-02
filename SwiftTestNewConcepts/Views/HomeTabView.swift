//
//  HomeTabView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct HomeTabView: View {
    @EnvironmentObject var viewModel: ItemViewModel
    @Binding var navigationPath: NavigationPath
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
        CustomNavigationBar(
            title: AppConstants.AppInfo.name,
            subtitle: AppConstants.Messages.goodMorning
        ) {
            Button(action: { showingProfile = true }) {
                Image(systemName: AppConstants.SystemImages.personCircle)
                    .font(.title2)
                    .foregroundColor(.accentColor)
            }
        } trailing: {
            HStack(spacing: 16) {
                Button(action: { showingAddItem = true }) {
                    Image(systemName: AppConstants.SystemImages.plusCircleFill)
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
                    Image(systemName: AppConstants.SystemImages.ellipsisCircle)
                        .font(.title2)
                        .foregroundColor(.accentColor)
                }
            }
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
        LoadingView()
    }
    
    private var emptyView: some View {
        EmptyStateView()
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
    NavigationStack {
        HomeTabView(navigationPath: .constant(NavigationPath()))
            .environmentObject(MockItemViewModel())
    }
}
