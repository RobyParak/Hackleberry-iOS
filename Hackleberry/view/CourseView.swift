//
//  CourseView.swift
//  Hackleberry
//

import SwiftUI

struct CourseView: View {
    let courseId : UUID
    let courses: [Course]
    @State private var course: Course?
    @State private var modules: [Module] = []
    @State private var selectedModuleId: UUID?
    @State private var topics: [Topic] = []
    @State private var navigateToLeaderboard = false
    @State private var leaderboardCourseId: UUID?
    
    let buttonHeight: CGFloat = 65 // button height for consistency
    
    var body: some View {
        VStack {
            // Navigation Bar
            NavigationBar(
                onLeaderboardsClicked: {
                    leaderboardCourseId = course?.id
                    navigateToLeaderboard = true // Trigger navigation
                },
                onCourseOverlayOpen: {
                },
                onStreakOverlayOpen: {
                },
                onBossHpOverlayOpen: {
                },
                currentCourse: course?.programmingLanguage ?? "", // No default, empty string if nil, the nav bar had a default icon as backup.
                courses: courses
            )
            
            // NavigationLink for LeaderboardView
            NavigationLink(
                destination: LeaderboardView(courseId: courseId, viewModel: LeaderboardViewModel(courseId: UUID())),
                isActive: $navigateToLeaderboard
            ) {
                EmptyView()
            }
            
            // Course Title
            Text(course?.name ?? "Loading...")
                .font(.title3)
                .bold()
                .foregroundStyle(.white)
                .padding(4)
            
            Text("Modules")
                .font(.headline)
                .foregroundColor(.gray)
                .padding(.bottom, 8)
            
            // Modules Grid
            if !modules.isEmpty {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    ForEach(modules, id: \.id) { module in
                        Button(action: {
                            withAnimation {
                                if selectedModuleId == module.id {
                                    selectedModuleId = nil
                                    topics = []
                                } else {
                                    selectedModuleId = module.id
                                    loadTopics(for: module.id)
                                }
                            }
                        }) {
                            Text(module.name)
                                .font(.headline)
                                .frame(maxWidth: .infinity, minHeight: buttonHeight)
                                .foregroundColor(Theme.white)
                                .background(module.isLocked ? Color.gray.opacity(0.7) : Color.blue)
                                .cornerRadius(8)
                        }
                        .disabled(module.isLocked) // Disable button if module is locked
                    }
                }
                .padding()
                
                // Display Topics if a Module is Selected
                if !topics.isEmpty, let selectedModule = modules.first(where: { $0.id == selectedModuleId }) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(selectedModule.name) Topics:")
                            .font(.headline)
                            .foregroundColor(Theme.white)
                            .padding(.vertical, 6)
                        
                        ForEach(topics, id: \.id) { topic in
                            NavigationLink(
                                destination: ExerciseListView(courseId:courseId, exercises: loadExercises(for: topic), topicName: topic.name)
                            ) {
                                Text(topic.name)
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: UIScreen.main.bounds.width * 0.95, minHeight: buttonHeight, alignment: .center)
                                    .foregroundColor(Theme.white)
                                    .background(Color.blue)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.blue, lineWidth: 1)
                                    )
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .transition(.slide)
                    .padding(.horizontal)
                    .frame(maxWidth: .infinity)
                }
            } else {
                ProgressView("Loading Modules...")
                    .frame(maxWidth: .infinity)
            }
            Spacer()
        }
        .applyHackleberryTheme()
        .onAppear {
            loadCourseAndModules()
        }
        .frame(maxWidth: .infinity)
    }
    
    private func loadCourseAndModules() {
        if let loadedCourses = MockDataLoader.loadMockCourse() {
            if let selectedCourse = loadedCourses.first(where: { $0.id == courseId }) {
                self.course = selectedCourse
                self.modules = selectedCourse.moduleIds.compactMap { id in
                    MockDataLoader.loadModule(byId: id.uuidString)
                }
                .sorted { $0.order < $1.order } // Sorting them
            }
        }
    }
    
    private func loadTopics(for moduleId: UUID) {
        if let loadedTopics = MockDataLoader.loadTopics(forModuleId: moduleId.uuidString) {
            self.topics = loadedTopics
        }
    }
    
    private func loadExercises(for topic: Topic) -> [Exercise] {
        guard let exercises: [Exercise] = MockDataLoader.loadExercise(forTopicId: topic.id.uuidString) else {
            return []
        }
        return exercises
    }
}
