//
//  AchievementDescriptionOverlay.swift
//  Hackleberry
//
import SwiftUI

struct AchievementDescriptionOverlay: View {
    var selectedAchievement: AchievementDetails
    var onDismiss: () -> Void

    var body: some View {
        VStack {
            Text(selectedAchievement.description)
                .font(.subheadline)
                .foregroundColor(Theme.white)
                .padding()
                .background(Theme.darkGray)
                .cornerRadius(8)
                .shadow(radius: 10)
                .padding(.horizontal, 16)
                .onTapGesture {
                    withAnimation {
                        onDismiss()
                    }
                }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.4))
        .onTapGesture {
            withAnimation {
                onDismiss()
            }
        }
    }
}

