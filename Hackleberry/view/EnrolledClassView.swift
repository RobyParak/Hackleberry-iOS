//
//  EnrolledClassView.swift
//  Hackleberry
//

import SwiftUI

struct EnrolledClassView: View {
    @ObservedObject var viewModel: EnrolledClassViewModel
    let student: Student
    
    var body: some View {
        let courses = viewModel.courses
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
            
            VStack(alignment: .leading) {
                ForEach(viewModel.courses) { course in
                    NavigationLink(destination: CourseView(courseId: course.id, courses: courses)) {
                        VStack {
                            // Course name
                            Text(course.name)
                                .font(.body)
                                .bold()
                                .foregroundColor(Theme.white)
                            
                            ProgressBar(
                                progress: 25.0 / 50.0, // Correctly mocked progress (50%)
                                currentValue: 25, // Mocked current value
                                maxValue: 50, // Mocked maximum value
                                backgroundColor: Theme.darkerWhite,
                                progressColor: Theme.orange,
                                textColor: Theme.white,
                                animated: true
                            )
                        }
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                    }
                }
            }
            .frame(width: UIScreen.main.bounds.width * 0.75) // Fixed width (75% of screen)
            .padding(.top, 16)
        }
        .navigationBarBackButtonHidden(true) // Disable back navigation
        .padding()
        .onAppear {
            viewModel.fetchCourses()
        }
    }
}
