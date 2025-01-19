//
//  NavigationBar.swift
//  Hackleberry
//
import SwiftUI

struct NavigationBar: View {
    let onLeaderboardsClicked: () -> Void
    let onCourseOverlayOpen: () -> Void
    let onStreakOverlayOpen: () -> Void
    let onBossHpOverlayOpen: () -> Void
    let currentCourse: String
    @State private var isBossHpOverlayVisible: Bool = false 

    var body: some View {
        HStack(spacing: 16) {
            NavigationItem(
                iconName: courseIconName(for: currentCourse),
                label: "Courses",
                onClick: onCourseOverlayOpen
            )
            NavigationItem(
                iconName: "streak",
                label: "Streak",
                onClick: onStreakOverlayOpen
            )
            NavigationItem(
                iconName: "leaderboard",
                label: "Leaderboards",
                onClick: onLeaderboardsClicked
            )
            NavigationItem(
                iconName: "virus_medium",
                label: "Boss HP",
                onClick: {
                    withAnimation {
                        isBossHpOverlayVisible = true
                    }
                }
            )
        }
        .padding(16)
        if isBossHpOverlayVisible {
            BossHpOverlay(isVisible: $isBossHpOverlayVisible)
        }
    }

    private func courseIconName(for course: String) -> String {
        switch course.lowercased() {
        case "java":
            return "java"
        case "c#":
            return "c_sharp"
        case "vue":
            return "vue"
        default:
            return "course"
        }
    }
}

struct NavigationItem: View {
    let iconName: String
    let label: String
    let onClick: () -> Void

    var body: some View {
        VStack {
            Image(iconName)
                .resizable()
                .frame(width: 45, height: 45)
                .onTapGesture {
                    onClick()
                }
            Text(label)
                .font(.system(size: 12))
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .padding(.top, 4)
        }
        .padding(.horizontal, 8)
    }
}
