//
//  EndExerciseViewPass.swift
//  Hackleberry
//

import SwiftUI

struct EndExerciseViewPass: View {
    @StateObject var viewModel: EndExerciseViewModel
    @EnvironmentObject var landingPageViewModel: LandingPageViewModel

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
                    Text("+\(viewModel.xpGained)XP")
                        .font(.title)
                        .foregroundColor(Theme.white)
                    
                    Text("x \(viewModel.streakBonus, specifier: "%.1f") (Streak Bonus)")
                        .font(.title3)
                        .foregroundColor(Theme.white)
                }
                .padding(.top, geometry.size.height * 0.02)
                
                ProgressBar(
                    progress: viewModel.currentXP / viewModel.maxXP,
                    currentValue: Int(viewModel.currentXP),
                    maxValue: Int(viewModel.maxXP),
                    backgroundColor: Theme.darkerWhite,
                    progressColor: Theme.orange,
                    textColor: Theme.white
                )
                .padding(.top, geometry.size.height * 0.01)
                
                Text("Level: \(viewModel.currentLevel)")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(.top, geometry.size.height * 0.02)
                
                VStack(spacing: geometry.size.height * 0.02) {
                    NavigationLink(destination: LeaderboardView(viewModel: LeaderboardViewModel(courseID: UUID()))) {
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
                            .environmentObject(landingPageViewModel)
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
        }
        .onAppear {
            viewModel.fetchData()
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

        let mockEndExerciseViewModel = EndExerciseViewModel()
        mockEndExerciseViewModel.xpGained = 10
        mockEndExerciseViewModel.streakBonus = 1.5
        mockEndExerciseViewModel.currentXP = 15
        mockEndExerciseViewModel.maxXP = 40
        mockEndExerciseViewModel.currentLevel = 4

        return NavigationView {
            EndExerciseViewPass(viewModel: mockEndExerciseViewModel)
                .environmentObject(mockLandingPageViewModel)
                .environmentObject(sessionManager) 
        }
    }
}
