//
//  ItemDetailView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct ItemDetailView: View {
    let item: Item
    @EnvironmentObject var viewModel: ItemViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var isEditing = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                headerSection
                
                // Content
                contentSection
                
                // Metadata
                metadataSection
                
                // Actions
                actionsSection
            }
            .padding()
        }
        .navigationTitle("Item Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") {
                    isEditing = true
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            EditItemView(item: item)
                .environmentObject(viewModel)
        }
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Priority and Category
            HStack {
                // Priority badge
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(item.priority.color))
                        .frame(width: 8, height: 8)
                    Text(item.priority.rawValue)
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(item.priority.color).opacity(0.1))
                )
                .foregroundColor(Color(item.priority.color))
                
                Spacer()
                
                // Category badge
                HStack(spacing: 6) {
                    Image(systemName: item.category.icon)
                        .font(.caption)
                    Text(item.category.rawValue)
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.accentColor.opacity(0.1))
                )
                .foregroundColor(.accentColor)
            }
            
            // Title
            Text(item.title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.leading)
        }
    }
    
    // MARK: - Content Section
    private var contentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Description")
                .font(.headline)
                .foregroundColor(.primary)
            
            Text(item.description)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(4)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
    }
    
    // MARK: - Metadata Section
    private var metadataSection: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Created")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(item.createdDate, style: .date)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Time")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(item.createdDate, style: .time)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
            }
            
            Divider()
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("ID")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(item.id.uuidString.prefix(8))
                        .font(.system(.caption, design: .monospaced))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Days Ago")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(daysSinceCreation)")
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
    
    // MARK: - Actions Section
    private var actionsSection: some View {
        VStack(spacing: 12) {
            Button(action: shareItem) {
                HStack {
                    Image(systemName: "square.and.arrow.up")
                    Text("Share Item")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.accentColor)
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            Button(action: deleteItem) {
                HStack {
                    Image(systemName: "trash")
                    Text("Delete Item")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red.opacity(0.1))
                .foregroundColor(.red)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
    
    // MARK: - Computed Properties
    private var daysSinceCreation: Int {
        Calendar.current.dateComponents([.day], from: item.createdDate, to: Date()).day ?? 0
    }
    
    // MARK: - Actions
    private func shareItem() {
        let shareContent = """
        \(item.title)
        
        \(item.description)
        
        Category: \(item.category.rawValue)
        Priority: \(item.priority.rawValue)
        Created: \(item.createdDate.formatted(date: .abbreviated, time: .shortened))
        """
        
        let activityVC = UIActivityViewController(
            activityItems: [shareContent],
            applicationActivities: nil
        )
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController?.present(activityVC, animated: true)
        }
    }
    
    private func deleteItem() {
        viewModel.deleteItem(item)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ItemDetailView(item: Item.sampleItems[0])
            .environmentObject(ItemViewModel())
    }
}
