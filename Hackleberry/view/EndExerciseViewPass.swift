//
//  EndExerciseViewPass.swift
//  Hackleberry
//

import SwiftUI

struct EndExerciseViewPass: View {
    let courseId: UUID
    //let response: StudentStatResponseDTO
    @EnvironmentObject var landingPageViewModel: LandingPageViewModel
    
    private let xpGained = 10
    private let streakBonus = 1.5
    private let currentXP = 15.0
    private let maxXP = 40.0
    private let currentLevel = 4
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                Spacer()
                    .frame(height: geometry.size.height * 0.05)
                
                Text("Congratulations!")
                    .font(.largeTitle)
                    .foregroundColor(Theme.white)
                    .padding(.bottom, 2)
                
                Text("You passed the exercise")
                    .font(.title3)
                    .foregroundColor(Theme.white)
                
                Spacer()
                ZStack {
                    Image("mascot")
                        .resizable()
                        .frame(width: geometry.size.width * 0.25, height: geometry.size.width * 0.25)
                    
                    DynamicSpeechBubble {
                        Text("Good job!\nI knew you could do it!")
                            .foregroundColor(Color.black)
                            .font(.title3)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .offset(y: -geometry.size.height * 0.16)
                }
                
                VStack(spacing: geometry.size.height * 0.01) {
                    Text("+\(xpGained)XP")
                        .font(.title)
                        .foregroundColor(Theme.white)
                    
                    Text("x \(streakBonus, specifier: "%.1f") (Streak Bonus)")
                        .font(.title3)
                        .foregroundColor(Theme.white)
                }
                .padding(.top, geometry.size.height * 0.02)
                
                ProgressBar(
                    progress: currentXP / maxXP,
                    currentValue: Int(currentXP),
                    maxValue: Int(maxXP),
                    backgroundColor: Theme.darkerWhite,
                    progressColor: Theme.orange,
                    textColor: Theme.white,
                    animated: true
                )
                .padding(.top, geometry.size.height * 0.01)
                
                Text("Level: \(currentLevel)")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(.top, geometry.size.height * 0.02)
                
                VStack(spacing: geometry.size.height * 0.02) {
                    NavigationLink(destination: LeaderboardView(courseId: courseId,viewModel: LeaderboardViewModel(courseId: UUID()))) {
                        HStack {
                            Image("leaderboard")
                                .foregroundColor(Theme.orange)
                            Text("View Leaderboard >")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(Theme.white)
                                .padding(.vertical, 20)
                        }
                    }
                    
                    NavigationLink(
                        destination: LandingPageView()
                            .environmentObject(SessionManager.shared)
                            .environmentObject(LandingPageViewModel(sessionManager: SessionManager.shared))
                    ) {
                        Text("Next")
                            .font(.title3)
                            .padding(.vertical, 12)
                            .padding(.horizontal, 44)
                            .background(Theme.green)
                            .foregroundColor(Theme.white)
                            .cornerRadius(5)
                    }
                }
                .padding(.bottom, geometry.size.height * 0.05)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .applyHackleberryTheme()
            .navigationBarBackButtonHidden(true) // Disable back navigation
        }
    }
}

struct EndExerciseViewPass_Previews: PreviewProvider {
    static var previews: some View {
        let sessionManager = SessionManager.shared
        
        let mockLandingPageViewModel = LandingPageViewModel(sessionManager: sessionManager)
        mockLandingPageViewModel.student = Student(
            id: UUID(),
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            groupIds: []
        ) // Mock student data
        mockLandingPageViewModel.isPartOfGroup = true // Mock group status
        
        return NavigationView {
            EndExerciseViewPass(courseId: UUID())
                .environmentObject(mockLandingPageViewModel)
                .environmentObject(sessionManager)
        }
    }
}
