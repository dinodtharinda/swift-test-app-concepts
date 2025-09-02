//
//  EditItemView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct EditItemView: View {
    let item: Item
    @EnvironmentObject var viewModel: ItemViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String
    @State private var description: String
    @State private var selectedCategory: Item.Category
    @State private var selectedPriority: Item.Priority
    
    init(item: Item) {
        self.item = item
        _title = State(initialValue: item.title)
        _description = State(initialValue: item.description)
        _selectedCategory = State(initialValue: item.category)
        _selectedPriority = State(initialValue: item.priority)
    }
    
    private var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private var hasChanges: Bool {
        title != item.title ||
        description != item.description ||
        selectedCategory != item.category ||
        selectedPriority != item.priority
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basic Information") {
                    TextField("Title", text: $title)
                    TextField("Description", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Category") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(Item.Category.allCases, id: \.self) { category in
                            HStack {
                                Image(systemName: category.icon)
                                Text(category.rawValue)
                            }
                            .tag(category)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Priority") {
                    Picker("Priority", selection: $selectedPriority) {
                        ForEach(Item.Priority.allCases, id: \.self) { priority in
                            HStack {
                                Circle()
                                    .fill(Color(priority.color))
                                    .frame(width: 12, height: 12)
                                Text(priority.rawValue)
                            }
                            .tag(priority)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Item Information") {
                    HStack {
                        Text("Created")
                        Spacer()
                        Text(item.createdDate, style: .date)
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("ID")
                        Spacer()
                        Text(item.id.uuidString.prefix(8))
                            .font(.system(.caption, design: .monospaced))
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Edit Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveChanges()
                    }
                    .disabled(!isFormValid || !hasChanges)
                }
            }
        }
    }
    
    private func saveChanges() {
        // In a real app, you would update the item in your data store
        // For this demo, we'll remove the old item and add a new one
        let updatedItem = Item(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            description: description.trimmingCharacters(in: .whitespacesAndNewlines),
            category: selectedCategory,
            priority: selectedPriority,
            createdDate: item.createdDate // Keep original creation date
        )
        
        viewModel.deleteItem(item)
        viewModel.addItem(updatedItem)
        dismiss()
    }
}

#Preview {
    EditItemView(item: Item.sampleItems[0])
        .environmentObject(ItemViewModel())
}
