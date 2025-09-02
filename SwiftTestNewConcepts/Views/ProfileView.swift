//
//  ProfileView.swift
//  SwiftTestNewConcepts
//
//  Created by Dinod Tharinda on 2025-09-02.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var viewModel: ItemViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showingEditProfile = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    profileHeader
                    
                    // Stats Section
                    statsSection
                    
                    // Preferences Section
                    preferencesSection
                    
                    // About Section
                    aboutSection
                }
                .padding()
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Edit") {
                        showingEditProfile = true
                    }
                }
            }
            .sheet(isPresented: $showingEditProfile) {
                EditProfileView()
            }
        }
    }
    
    // MARK: - Profile Header
    private var profileHeader: some View {
        VStack(spacing: 16) {
            // Profile Image
            Circle()
                .fill(
                    LinearGradient(
                        colors: [.accentColor, .accentColor.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: AppConstants.UI.profileImageSize, height: AppConstants.UI.profileImageSize)
                .overlay {
                    Text(AppConstants.UserInfo.initials)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            
            VStack(spacing: 4) {
                Text(AppConstants.UserInfo.name)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(AppConstants.UserInfo.role)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(AppConstants.UserInfo.bio)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color(.systemGray6))
                    .clipShape(Capsule())
            }
        }
    }
    
    // MARK: - Stats Section
    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your Stats")
                .font(.headline)
                .fontWeight(.semibold)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                StatsCard(
                    title: "Total Items",
                    value: "\(viewModel.items.count)",
                    icon: "list.bullet",
                    color: .blue
                )
                
                StatsCard(
                    title: "High Priority",
                    value: "\(viewModel.priorityStats[.high] ?? 0)",
                    icon: "exclamationmark.triangle",
                    color: .red
                )
                
                StatsCard(
                    title: "Categories",
                    value: "\(Item.Category.allCases.count)",
                    icon: "folder",
                    color: .green
                )
            }
        }
    }
    
    // MARK: - Preferences Section
    private var preferencesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Preferences")
                .font(.headline)
                .fontWeight(.semibold)
            
            VStack(spacing: 12) {
                PreferenceRow(
                    icon: "bell",
                    title: "Notifications",
                    subtitle: "Get notified about updates",
                    hasToggle: true
                )
                
                PreferenceRow(
                    icon: "moon",
                    title: "Dark Mode",
                    subtitle: "System preference",
                    hasToggle: true
                )
                
                PreferenceRow(
                    icon: "globe",
                    title: "Language",
                    subtitle: "English",
                    hasToggle: false
                )
                
                PreferenceRow(
                    icon: "icloud",
                    title: "iCloud Sync",
                    subtitle: "Sync across devices",
                    hasToggle: true
                )
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
    // MARK: - About Section
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("About")
                .font(.headline)
                .fontWeight(.semibold)
            
            CardView {
                VStack(spacing: 12) {
                    InfoRow(
                        icon: "info.circle",
                        title: "App Version",
                        value: AppConstants.AppInfo.version
                    )
                    
                    InfoRow(
                        icon: "hammer",
                        title: "Build Number",
                        value: AppConstants.AppInfo.buildNumber
                    )
                    
                    InfoRow(
                        icon: "calendar",
                        title: "Member Since",
                        value: AppConstants.UserInfo.memberSince
                    )
                    
                    InfoRow(
                        icon: "heart",
                        title: "Made with",
                        value: "SwiftUI & Love"
                    )
                }
            }
        }
    }
}

// MARK: - Supporting Views

struct PreferenceRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let hasToggle: Bool
    @State private var isToggled = true
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.accentColor)
                .frame(width: AppConstants.UI.iconSize)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if hasToggle {
                Toggle("", isOn: $isToggled)
                    .labelsHidden()
            } else {
                Image(systemName: AppConstants.SystemImages.chevronRight)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = AppConstants.UserInfo.name
    @State private var role = AppConstants.UserInfo.role
    @State private var bio = AppConstants.UserInfo.bio
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Information") {
                    TextField("Name", text: $name)
                    TextField("Role", text: $role)
                    TextField("Bio", text: $bio)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(ItemViewModel())
}
