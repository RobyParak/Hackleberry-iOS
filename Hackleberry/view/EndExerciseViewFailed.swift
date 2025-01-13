//
//  EndExerciseViewFailed.swift
//  Hackleberry
//
import SwiftUI

struct ExerciseViewFailed: View {
    //let response: StudentStatResponseDTO
    @EnvironmentObject var landingPageViewModel: LandingPageViewModel

    var body: some View {
        GeometryReader { geometry in
            VStack {
                Spacer()
                    .frame(height: geometry.size.height * 0.1)
                
                Text("Exercise failed")
                    .font(.largeTitle)
                    .foregroundColor(Theme.white)
                    .padding(.bottom, 10)
                
                Text("You have made too many mistakes")
                    .font(.title3)
                    .foregroundColor(Theme.white)
                    .padding(.bottom, 2)
                
                
                Text("No worries! You can retry these exercises as many times as you want.")
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .foregroundColor(Theme.white.opacity(0.8))
                    .padding(.horizontal, 20)
                
                Spacer()
                Spacer()
                
                ZStack {
                    Image("mascot")
                        .resizable()
                        .frame(width: geometry.size.width * 0.3, height: geometry.size.width * 0.3)
                        .padding()
                    
                    DynamicSpeechBubble {
                        Text("You know what they say:\nFailure is the greatest teacher!")
                            .foregroundColor(Color.black)
                            .font(.title3)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .offset(y: -geometry.size.height * 0.16)
                }
                
                Spacer()
                
                NavigationLink(
                    destination: LandingPageView()
                        .environmentObject(landingPageViewModel)
                ) {
                    Text("Back to course")
                        .font(.title3)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 24)
                        .background(Theme.green)
                        .foregroundColor(Theme.white)
                        .cornerRadius(5)
                }
                .padding(.bottom, geometry.size.height * 0.1)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .applyHackleberryTheme()
            .navigationBarBackButtonHidden(true) // Disable back navigation
        }
    }
}

struct ExerciseViewFailed_Previews: PreviewProvider {
    static var previews: some View {
        let sessionManager = SessionManager.shared

        // Create a mock LandingPageViewModel
        let mockLandingPageViewModel = LandingPageViewModel(sessionManager: sessionManager)
        mockLandingPageViewModel.student = Student(
            id: UUID(),
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            groupIds: []
        )
        mockLandingPageViewModel.isPartOfGroup = true

        return NavigationView {
            ExerciseViewFailed()
                .environmentObject(mockLandingPageViewModel)
                .environmentObject(sessionManager) 
        }
    }
}
