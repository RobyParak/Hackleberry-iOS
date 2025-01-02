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
                Image("mascot-placeholder") // Replace with actual mascot image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                Text("Welcome back,\n\(student.firstName)!")
                    .font(.headline)
                    .padding(.horizontal)
            }
            .padding(.top, 16)
            
            // Streak section
            VStack(spacing: 8) {
                Text("Your current streak: 3")
                    .font(.subheadline)
                HStack(spacing: 8) {
                    ForEach(["M", "T", "W", "T", "F", "S", "S"], id: \.self) { day in
                        Circle()
                            .fill(day == "M" || day == "T" || day == "W" ? Color.purple : Color.gray)
                            .frame(width: 20, height: 20)
                    }
                }
            }
            
            // Course progress section
            Text("Your current courses")
                .font(.title2)
                .bold()
                .padding(.top, 16)
            
            ScrollView {
                VStack(spacing: 8) {
             //   ForEach(viewModel.courses) { course in
                        Button(action: {
                            // Handle course button tap
                        }) {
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
                                    Rectangle()
                                        .fill(Color.orange)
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
        .padding()
        .onAppear {
            viewModel.fetchCourses()
        }
    }
}


