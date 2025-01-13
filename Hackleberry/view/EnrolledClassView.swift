//
//  EnrolledClassView.swift
//  Hackleberry
//
import SwiftUI

struct EnrolledClassView: View {
    @ObservedObject var viewModel: EnrolledClassViewModel
    let student: Student
    
    var body: some View {
        VStack(spacing: 16) {
            // Mascot with speech bubble
            VStack(spacing: 8) {
                Image("mascot")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                Text("Welcome back,\n\(student.firstName)!")
                    .font(.headline)
                    .padding(.horizontal)
            }
            .padding(.top, 16)
            
            StreakComponent(
                streakNumber: 3,
                streakFreezeAvailable: true,
                lastStreakDay: "2025-01-11"
            )
            
            // Course progress section
            Text("Your current courses")
                .font(.title2)
                .bold()
                .padding(.top, 16)
            
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(viewModel.courses) { course in
                        NavigationLink(destination: CourseView(courseId: course.id)) {
                            HStack {
                                HStack {
                                    Text("course.name")
                                        .font(.body)
                                        .bold()
                                        .foregroundColor(.white)
                                    Spacer()
                                    ZStack(alignment: .leading) {
                                        Rectangle()
                                            .fill(Color.gray.opacity(0.3))
                                            .frame(height: 8)
                                       //TODO add progression bar here once API gives us the data
                                    }
                                    .frame(width: 200)
                                }
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(8)
                                // }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
            }
            .padding()
            .onAppear {
                viewModel.fetchCourses()
            }
        }
    }
}
    
