//
//  StudentProfileView.swift
//  Hackleberry
//

import SwiftUI

struct StudentProfileView: View {
    @StateObject private var viewModel = StudentProfileViewModel()
    @State private var isEditing = false
    @State private var updatedNickname = ""
    @State private var updatedEmail = ""
    
    let student: Student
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
                
                Text("\(student.firstName) \(student.lastName)")
                    .font(.title)
                    .padding(.vertical, 10)
                
                // Profile Details
                VStack(spacing: 20) {
                    // Classes and Student Number need to be fetched from API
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
                            Text(student.studentNumber ?? "none")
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
                            .frame(height: standardHeight, alignment: .leading) // Keep height consistent
                            .foregroundColor(.white)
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
                            .foregroundColor(.white)
                    } else {
                        Text(student.email)
                            .font(.headline)
                            .frame(height: standardHeight, alignment: .leading) // Keep height consistent
                            .foregroundColor(.white)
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
                
            }
            .overlay(
                JoinClassOverlay(isPresented: $isJoinClassOverlayPresented)
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .navigationBarTitleDisplayMode(.inline)
        .applyHackleberryTheme()
    }
}

//.alert(isPresented: $viewModel.showError) {
// Alert(title: Text("Error"), message: Text(viewModel.errorMessage ?? "An unknown error occurred"), dismissButton: .default(Text("OK")))

struct StudentProfileView_Previews: PreviewProvider {
    static var previews: some View {
        StudentProfileView(
            student: Student(
                id: UUID(),
                firstName: "Tudor Matei",
                lastName: "Nosca",
                email: "tdr.nsk@gmail.com",
                nickname: "Tudorissimo",
                studentNumber: "678459"
            )
        )
    }
}
