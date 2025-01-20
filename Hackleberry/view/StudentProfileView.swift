//
//  StudentProfileView.swift
//  Hackleberry
//

import SwiftUI

struct StudentProfileView: View {
    @ObservedObject var viewModel: StudentProfileViewModel
    @State private var isEditing = false
    @State private var updatedNickname = ""
    @State private var updatedEmail = ""
    @State private var selectedAchievement: AchievementDetails?
    
    let studentId: UUID
    @State private var isJoinClassOverlayPresented = false
    private let standardHeight: CGFloat = 44
    private let buttonWidth: CGFloat = 99
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Image("profile_overview_banner")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .clipped()
                
                if let student = viewModel.student {
                    // Display student information
                    Text("\(student.firstName) \(student.lastName)")
                        .font(.title)
                        .padding(.vertical, 10)
                    
                    VStack(spacing: 20) {
                        // Classes and Student Number
                        HStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Classes:")
                                    .font(.body)
                                Text("23/24 IT1A\n24/25 IT2B")
                                    .font(.headline)
                            }
                            Spacer()
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Student Number:")
                                    .font(.body)
                                Text(student.studentNumber ?? "None")
                                    .font(.headline)
                            }
                        }
                        .padding(.horizontal, 40)
                        
                        // Join Another Group Button
                        Button(action: {
                            isJoinClassOverlayPresented = true
                        }) {
                            Text("Join another group")
                                .font(.headline)
                                .padding()
                                .frame(height: standardHeight)
                                .frame(maxWidth: .infinity)
                                .background(Theme.purple)
                                .foregroundColor(Theme.white)
                                .cornerRadius(8)
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Leaderboard Nickname:")
                            .font(.footnote)
                        
                        if isEditing {
                            TextField("Enter nickname", text: $updatedNickname)
                                .font(.headline)
                                .padding(8)
                                .frame(height: standardHeight)
                                .background(
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(Theme.darkGray)
                                )
                                .foregroundColor(.white)
                        } else {
                            Text(student.nickname)
                                .font(.headline)
                                .frame(height: standardHeight, alignment: .leading)
                                .foregroundColor(Theme.white)
                        }
                        
                        Text("Email Address:")
                            .font(.footnote)
                            .padding(.top)
                        
                        if isEditing {
                            TextField("Enter email", text: $updatedEmail)
                                .font(.headline)
                                .padding(8)
                                .frame(height: standardHeight)
                                .background(
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(Theme.darkGray)
                                )
                                .foregroundColor(Theme.white)
                        } else {
                            Text(student.email)
                                .font(.headline)
                                .frame(height: standardHeight, alignment: .leading)
                                .foregroundColor(Theme.white)
                        }
                        
                        Button(action: {
                            if isEditing {
                                // Save action
                                viewModel.updateStudentDetails(
                                    id: student.id,
                                    firstName: student.firstName,
                                    lastName: student.lastName,
                                    nickname: updatedNickname,
                                    email: updatedEmail
                                )
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                                    viewModel.getStudentById(id: student.id)
                                }
                            } else {
                                // Start editing
                                updatedNickname = student.nickname
                                updatedEmail = student.email
                            }
                            isEditing.toggle()
                        }) {
                            HStack {
                                Text(isEditing ? "Save" : "Edit")
                                Image(systemName: isEditing ? "checkmark" : "pencil")
                            }
                            .font(.headline)
                            .frame(width: buttonWidth, height: standardHeight)
                            .padding(.horizontal)
                            .background(Color.purple)
                            .foregroundColor(Theme.white)
                            .cornerRadius(6)
                        }
                        .padding(.top)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(40)
                    .background(Theme.almostBlack)
                    
                    if let stats = viewModel.studentStats {
                        VStack(alignment: .leading) {
                            Text("Player Level: \(stats.level)")
                                .font(.title3)
                                .foregroundColor(Theme.white)
                                .bold()
                                .padding(.top)
                                .padding(.leading, 40)
                            
                            ProgressBar(
                                progress: Double(stats.totalXP) / Double(stats.totalXP + stats.xpToNextLevel),
                                currentValue: stats.totalXP,
                                maxValue: stats.totalXP + stats.xpToNextLevel,
                                backgroundColor: Color.gray.opacity(0.2),
                                progressColor: Color.purple,
                                textColor: Color.white,
                                animated: true
                            )
                            // Current Streak
                            HStack(spacing: 8) {
                                Text("Current Streak: \(stats.streakNumber)")
                                    .font(.headline)
                                    .foregroundColor(Theme.white)
                                
                                if stats.streakFreezeAvailable {
                                    HStack {
                                        Image("streak_freeze")
                                            .resizable()
                                            .frame(width: 16, height: 16)
                                        Text("Freeze available")
                                            .font(.subheadline)
                                            .foregroundColor(Theme.white)
                                    }
                                }
                            }
                            .padding(.leading, 40)
                            .padding(.top, 8)
                            
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Achievements:")
                                .font(.title3)
                                .foregroundColor(Theme.white)
                            
                            if viewModel.studentAchivements.isEmpty {
                                Text("No achievements yet")
                                    .font(.subheadline)
                                    .foregroundColor(Theme.darkerWhite)
                                    .padding(.bottom, 16)
                            } else {
                                AchievementsGridView(
                                    selectedAchievement: $selectedAchievement,
                                    achievements: viewModel.studentAchivements
                                )
                                .padding(.bottom, 16)
                            }
                        }
                        .padding(.horizontal, 40)
                        .padding(.top)
                        
                    } else if viewModel.showError {
                        Text(viewModel.errorMessage ?? "An error occurred.")
                            .foregroundColor(.red)
                    } else {
                        LoadingView(message: "Loading your personal data...\nHang on tight!")
                    }
                }
                VStack(spacing: 0) {
                    Button(action: {
                        viewModel.logOut(id: studentId)
                    }) {
                        Text("Log Out")
                            .font(.headline)
                            .padding()
                            .frame(height: standardHeight)
                            .frame(maxWidth: .infinity)
                            .background(Theme.purple)
                            .foregroundColor(Theme.white)
                            .cornerRadius(8)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 20)
                }
            }
            .refreshable {
                viewModel.getStudentById(id: studentId) // pull to refresh
            }
            .onAppear {
                viewModel.loadStudentData(id: studentId)
                
                UINavigationBar.appearance().scrollEdgeAppearance = UINavigationBarAppearance.hackleberryAppearance()
                UINavigationBar.appearance().standardAppearance = UINavigationBarAppearance.hackleberryAppearance()
                UINavigationBar.appearance().compactAppearance = UINavigationBarAppearance.hackleberryAppearance()
            }
            .navigationBarTitleDisplayMode(.inline)
            .applyHackleberryTheme()
        }
        .overlay {
            JoinClassOverlay(isPresented: $isJoinClassOverlayPresented)
        }
        .edgesIgnoringSafeArea(.bottom)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct AchievementsGridView: View {
    @Binding var selectedAchievement: AchievementDetails?
    var achievements: [AchievementDetails]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 16)], spacing: 16) {
            ForEach(achievements, id: \.name) { achievement in
                VStack {
                    AsyncImage(url: URL(string: achievement.fileUrl)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                            .onTapGesture {
                                withAnimation {
                                    selectedAchievement = achievement
                                }
                            }
                    } placeholder: {
                        ProgressView()
                            .frame(width: 60, height: 60)
                    }

                    Text(achievement.name)
                        .font(.headline)
                        .foregroundColor(Theme.white)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
                .cornerRadius(8)
            }
        }
        .padding(.horizontal, 16)
    }
}
