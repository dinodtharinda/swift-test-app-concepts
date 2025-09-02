//
//  ItemViewModel.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import Foundation
import SwiftUI

// MARK: - ViewModel (ObservableObject)
@MainActor
class ItemViewModel: ObservableObject {
    @Published var items: [Item] = []
    @Published var selectedCategory: Item.Category? = nil
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    
    // Computed property for filtered items
    var filteredItems: [Item] {
        var result = items
        
        // Filter by category
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            result = result.filter { item in
                item.title.lowercased().contains(searchText.lowercased()) ||
                item.description.lowercased().contains(searchText.lowercased())
            }
        }
        
        // Sort by priority and date
        return result.sorted { first, second in
            if first.priority != second.priority {
                return first.priority.rawValue > second.priority.rawValue
            }
            return first.createdDate > second.createdDate
        }
    }
    
    // Get items count by priority
    var priorityStats: [Item.Priority: Int] {
        Dictionary(grouping: items, by: { $0.priority })
            .mapValues { $0.count }
    }
    
    init() {
        loadItems()
    }
    
    // MARK: - Methods
    func loadItems() {
        isLoading = true
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.items = Item.sampleItems
            self.isLoading = false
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
        withAnimation(.easeInOut) {
            selectedCategory = selectedCategory == category ? nil : category
        }
    }
    
    func clearFilters() {
        withAnimation(.easeInOut) {
            selectedCategory = nil
            searchText = ""
        }
    }
    
    func getItemsCount(for category: Item.Category) -> Int {
        items.filter { $0.category == category }.count
    }
}
