//
//  LandingPageView.swift
//  Hackleberry
//

import SwiftUI

struct LandingPageView: View {
    @EnvironmentObject var landingPageViewModel: LandingPageViewModel
    @StateObject private var enrolledClassViewModel = EnrolledClassViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if let student = landingPageViewModel.student {
                    // Profile Icon
                    HStack {
                        Spacer()
                        NavigationLink(destination: StudentProfileView(viewModel: StudentProfileViewModel(), studentId: student.id)) {
                            VStack {
                                Image("profile_icon")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                Text("Profile")
                                    .font(.caption)
                                    .foregroundColor(Theme.white)
                            }
                            .padding(.trailing)
                        }
                    }
                    .padding()
                    
                    // If the student does not have a group yet, show the EmptyHomepage
                    if let isPartOfGroup = landingPageViewModel.isPartOfGroup {
                        if isPartOfGroup {
                            EnrolledClassView(viewModel: enrolledClassViewModel, student: student)
                        } else {
                            EmptyHomepageView(student: student)
                        }
                    } else {
                        LoadingView(message: "Checking group membership...")
                    }
                } else {
                    LoadingView(message: "Loading your data...\nHang on tight!")
                }
            }
            .onAppear {
                landingPageViewModel.checkStudentStatus()
            }
            .applyHackleberryTheme()
            .navigationBarHidden(true)
        }
    }
}
