//
//  NavigationBar.swift
//  Hackleberry
//
import SwiftUI

struct NavigationBar: View {
    enum ActiveOverlay {
        case bossHp
        case streak
        case course
    }
    
    let onLeaderboardsClicked: () -> Void
    let onCourseOverlayOpen: () -> Void
    let onStreakOverlayOpen: () -> Void
    let onBossHpOverlayOpen: () -> Void
    let currentCourse: String
    let courses: [Course]
    @State private var activeOverlay: ActiveOverlay? = nil
    @State private var selectedCourse: Course? = nil
    @State private var navigateToCourse: Bool = false
    
    var body: some View {
        HStack(spacing: 16) {
            NavigationItem(
                iconName: courseIconName(for: currentCourse),
                label: "Courses",
                onClick: {
                    withAnimation {
                        activeOverlay = .course
                    }
                }
            )
            NavigationItem(
                iconName: "streak",
                label: "Streak",
                onClick: {
                    withAnimation {
                        activeOverlay = .streak
                    }
                }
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
                        activeOverlay = .bossHp
                    }
                }
            )
        }
        .padding(16)
        
        // Overlays
        if let overlay = activeOverlay {
            switch overlay {
            case .bossHp:
                BossHpOverlay(isVisible: .constant(true), onClose: { activeOverlay = nil })
            case .streak:
                StreakOverlay(isVisible: .constant(true), onClose: { activeOverlay = nil })
            case .course:
                CourseOverlay(courses: courses, onSelectCourse: { selectedCourse in
                    print("Selected Course: \(selectedCourse.id)")
                    self.selectedCourse = selectedCourse
                    DispatchQueue.main.async {
                        self.navigateToCourse = true
                    }
                    activeOverlay = nil
                })
                .transition(.move(edge: .top))
            }
        }
        
        // NavigationLink for CourseView
        if let selectedCourse {
            NavigationLink(
                destination: CourseView(courseId: selectedCourse.id, courses: courses),
                isActive: $navigateToCourse
            ) {
                EmptyView()
            }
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
