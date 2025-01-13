//
//  EnrolledClassView.swift
//  Hackleberry
//

import SwiftUI

struct EnrolledClassView: View {
    @ObservedObject var viewModel: EnrolledClassViewModel
    let student: Student
    
    var body: some View {
        ScrollView {
            VStack {
                DynamicSpeechBubble {
                    Text("Welcome back,\n\(student.firstName)!")
                        .font(.headline)
                        .foregroundColor(Theme.darkGray)
                        .multilineTextAlignment(.center)
                        .padding(10)
                        .background(Theme.white)
                        .cornerRadius(8)
                }
                Image("mascot")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }
            .padding(.top, 16)
            
            StreakComponent(
                streakNumber: 5,
                streakFreezeAvailable: true,
                lastStreakDay: "2025-01-12"
            )
            
            // Course progress section
            Text("Your current courses")
                .font(.title2)
                .bold()
                .padding(.top, 16)
            
            
            VStack(spacing: 16) {
                ForEach(viewModel.courses) { course in
                    NavigationLink(destination: CourseView(courseId: course.id)) {
                        VStack {
                            // Course name
                            Text(course.name)
                                .font(.body)
                                .bold()
                                .foregroundColor(Theme.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            // Progress bar
                            ProgressBar(
                                progress: 0.94, // Mocked progress
                                currentValue: 94, // Mocked current value
                                maxValue: 100, // Mocked maximum value
                                backgroundColor: Theme.darkerWhite,
                                progressColor: Theme.orange,
                                textColor: Theme.white,
                                animated: true
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding()
                        .frame(width: UIScreen.main.bounds.width * 0.75) // Fixed width (75% of screen)
                        .background(Color.blue)
                        .cornerRadius(8)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .padding(.top, 16)
        }
        .navigationBarBackButtonHidden(true) // Disable back navigation
        .padding()
        .onAppear {
            viewModel.fetchCourses()
        }
    }
}
