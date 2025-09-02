//
//  ItemViewModel.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import Foundation
import SwiftUI

// MARK: - ViewModel Protocol
protocol ItemViewModelProtocol: ObservableObject {
    var items: [Item] { get set }
    var selectedCategory: Item.Category? { get set }
    var searchText: String { get set }
    var isLoading: Bool { get set }
    
    var filteredItems: [Item] { get }
    var priorityStats: [Item.Priority: Int] { get }
    
    func loadItems()
    func addItem(_ item: Item)
    func deleteItem(_ item: Item)
    func toggleCategory(_ category: Item.Category)
    func clearFilters()
    func getItemsCount(for category: Item.Category) -> Int
}

// MARK: - ViewModel Implementation
@MainActor
final class ItemViewModel: ItemViewModelProtocol {
    @Published var items: [Item] = []
    @Published var selectedCategory: Item.Category? = nil
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    
    // MARK: - Computed Properties
    var filteredItems: [Item] {
        items
            .filtered(by: selectedCategory)
            .filtered(by: searchText)
            .sorted { first, second in
                if first.priority != second.priority {
                    return first.priority.rawValue > second.priority.rawValue
                }
                return first.createdDate > second.createdDate
            }
    }
    
    var priorityStats: [Item.Priority: Int] {
        items.priorityStats
    }
    
    // MARK: - Initialization
    init() {
        loadItems()
    }
    
    // MARK: - Public Methods
    func loadItems() {
        isLoading = true
        
        // Simulate network delay
        Task {
            try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
            
            await MainActor.run {
                self.items = Item.sampleItems
                self.isLoading = false
            }
        }
    }
    
    func addItem(_ item: Item) {
        withAnimation(.spring()) {
            items.append(item)
        }
    }
    
    func deleteItem(_ item: Item) {
        withAnimation(.spring()) {
            items.removeAll { $0.id == item.id }
        }
    }
    
    func toggleCategory(_ category: Item.Category) {
        withAnimation(.easeInOut(duration: AppConstants.UI.animationDuration)) {
            selectedCategory = selectedCategory == category ? nil : category
        }
    }
    
    func clearFilters() {
        withAnimation(.easeInOut(duration: AppConstants.UI.animationDuration)) {
            selectedCategory = nil
            searchText = ""
        }
    }
    
    func getItemsCount(for category: Item.Category) -> Int {
        items.filter { $0.category == category }.count
    }
}

// MARK: - Mock ViewModel for Previews
final class MockItemViewModel: ItemViewModelProtocol {
    @Published var items: [Item] = Item.sampleItems
    @Published var selectedCategory: Item.Category? = nil
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    
    var filteredItems: [Item] { items }
    var priorityStats: [Item.Priority: Int] { items.priorityStats }
    
    func loadItems() {}
    func addItem(_ item: Item) {}
    func deleteItem(_ item: Item) {}
    func toggleCategory(_ category: Item.Category) {}
    func clearFilters() {}
    func getItemsCount(for category: Item.Category) -> Int { 5 }
}
