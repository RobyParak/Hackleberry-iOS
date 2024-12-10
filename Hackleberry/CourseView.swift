//
//  CourseView.swift
//  Hackleberry
//

import SwiftUI

struct CourseView: View {
    @State private var course: Course?
    @State private var modules: [Module] = []
    @State private var selectedModuleId: UUID?
    @State private var topics: [Topic] = []

    let buttonHeight: CGFloat = 65 // button height for consistency

    var body: some View {
        VStack {
            // Navigation Bar
            NavigationBar(
                onLeaderboardsClicked: {
                    print("Leaderboards Clicked")
                },
                onCourseOverlayOpen: {
                    print("Course Overlay Opened")
                },
                onStreakOverlayOpen: {
                    print("Streak Overlay Opened")
                },
                onBossHpOverlayOpen: {
                    print("Boss HP Overlay Opened")
                },
                currentCourse: course?.name ?? "Java Fundamentals"
            )

            // Course Title
            Text(course?.name ?? "Loading...")
                .font(.title3)
                .bold()
                .foregroundStyle(.white)
                .padding(4)

            Text("Modules")
                .font(.subheadline)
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
                                .foregroundColor(.white)
                                .background(Color.blue)
                                .cornerRadius(8)
                        }
                    }
                }
                .padding()

                // Display Topics if a Module is Selected
                if !topics.isEmpty, let selectedModule = modules.first(where: { $0.id == selectedModuleId }) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(selectedModule.name) Topics:")
                            .font(.headline)
                            .padding(.top, 10)

                        ForEach(topics, id: \.id) { topic in
                            NavigationLink(destination: EmptyTopicView()) {
                                Text("• \(topic.name)")
                                    .font(.body)
                                    .padding()
                                    .frame(maxWidth: .infinity, minHeight: buttonHeight, alignment: .leading)
                                    .foregroundColor(.blue)
                                    .background(Color.white)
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
                }

            } else {
                ProgressView("Loading Modules...")
            }

            Spacer()
        }
        .onAppear {
            loadCourseAndModules()
        }
    }

    private func loadCourseAndModules() {
        if let loadedCourse = MockDataLoader.loadCourse() {
            self.course = loadedCourse
            self.modules = loadedCourse.moduleIds.compactMap { id in
                MockDataLoader.loadModule(byId: id.uuidString)
            }
            .sorted { $0.order < $1.order } // Sorting them
        }
    }

    private func loadTopics(for moduleId: UUID) {
        if let loadedTopics = MockDataLoader.loadTopics(forModuleId: moduleId.uuidString) {
            self.topics = loadedTopics
        }
    }
}

struct EmptyTopicView: View {
    var body: some View {
        Text("This is an empty view for now.")
            .font(.title2)
            .foregroundColor(.gray)
    }
}

struct CourseView_Previews: PreviewProvider {
    static var previews: some View {
        CourseView()
    }
}
