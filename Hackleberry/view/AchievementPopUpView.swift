//
//  AchievementPopUpView.swift
//  Hackleberry
//
import SwiftUI

struct AchievementPopupView: View {
    let achievement: AchievementDetails

    @State private var isVisible: Bool = true

    var body: some View {
        if isVisible {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: achievement.imageUrl)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                } placeholder: {
                    ProgressView()
                        .frame(width: 100, height: 100)
                }

                Text("New Achievement Unlocked!")
                    .font(.headline)
                    .foregroundColor(.primary)

                Text(achievement.name)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.accentColor)

                Text(achievement.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Button(action: {
                    withAnimation {
                        isVisible = false
                    }
                }) {
                    Text("Close")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white)
                    .shadow(radius: 10)
            )
            .padding(32)
            .transition(.scale)
            .zIndex(1)
            applyHackleberryTheme()
        }
    }
}
