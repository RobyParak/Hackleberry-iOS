//
//  LandingPageView.swift
//  Hackleberry
//
// this needs a viewModel file to handle the logic:
// check if the user is logged in, if not this needes to go to the login page
// if logged in then check if student is part of a group.
// no group needs joinClassView, if group then need to make API call to get courses

import SwiftUI

struct LandingPageView: View {
    @EnvironmentObject var landingPageViewModel: LandingPageViewModel
    @EnvironmentObject var sessionManager: SessionManager 
    @StateObject private var enrolledClassViewModel = EnrolledClassViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if let student = landingPageViewModel.student {
                    // Profile Icon
                    HStack {
                        Spacer()
                        VStack {
                            NavigationLink(destination: StudentProfileView(student: student)) {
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
                    }
                    
                    // If the student does not have a group yet, show the EmptyHomepage
                    if let isPartOfGroup = landingPageViewModel.isPartOfGroup {
                        if isPartOfGroup {
                            EnrolledClassView(viewModel: enrolledClassViewModel, student: student)
                        } else {
                            EmptyHomepageView(student: student)
                        }
                    } else {
                        ProgressView("Checking group membership...")
                    }
                } else {
                    // Redirect to LoginView
                    NavigationLink(destination: LoginView()) {
                        Text("Redirecting to login...")
                    }
                }
            }
            .onAppear {
                landingPageViewModel.checkStudentStatus()
            }
            .applyHackleberryTheme()
        }
    }
}

struct LandingPageView_Previews: PreviewProvider {
    static var previews: some View {
        let sessionManager = SessionManager.shared
        sessionManager.logIn(studentID: "12345", jwtToken: "mockToken", refreshToken: "mockRefreshToken")

        return LandingPageView()
            .environmentObject(sessionManager)
            .environmentObject(LandingPageViewModel(sessionManager: sessionManager))
    }
}
