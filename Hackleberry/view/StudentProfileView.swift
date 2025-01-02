//
//  StudentProfileView.swift
//  Hackleberry
//

import SwiftUI

struct StudentProfileView: View {
    let student: Student
    @State private var isJoinClassOverlayPresented = false

    var body: some View {
        VStack(spacing: 0) {
            // Banner
            Image("profile_overview_banner")
                .resizable()
                .scaledToFill()
                .frame(height: 150)
                .clipped()

            // First and Last Name (Below Banner)
            Text("\(student.firstName) \(student.lastName)")
                .font(.title)
                .padding(.top, 10)

            // Profile Details
            VStack(spacing: 20) {
                // Classes and Student Number need to be fetched from API
                HStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Classes:")
                            .font(.headline)
                        Text("23/24 IT1A\n24/25 IT2B")
                            .font(.subheadline)
                    }
                    Spacer()
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Student Number:")
                            .font(.headline)
                        Text(student.studentNumber ?? "none")
                            .font(.subheadline)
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
                        .frame(maxWidth: .infinity)
                        .background(Theme.purple)
                        .foregroundColor(Theme.white)
                        .cornerRadius(8)
                }
                .padding(.horizontal, 40)
            }

                VStack(alignment: .leading) {
                    Text("Leaderboard Nickname:")
                        .font(.headline)
                    Text(student.nickname)
                        .font(.subheadline)

                    Text("Email Address:")
                        .font(.headline)
                    Text(student.email)
                        .font(.subheadline)

                    // Edit Button Inside the Box
                    Button(action: {
                        // Action for editing profile
                    }) {
                        HStack {
                            Text("Edit")
                            Image(systemName: "pencil")
                        }
                        .font(.headline)
                        .padding(14)
                        .background(Color.purple)
                        .foregroundColor(Theme.white)
                        .cornerRadius(6)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .top)
                .padding(25)
                .background(Theme.darkGray)
                .cornerRadius(8)
                .padding()
        }
        .overlay(
            JoinClassOverlay(isPresented: $isJoinClassOverlayPresented)
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarTitleDisplayMode(.inline)
        .applyHackleberryTheme()
    }
}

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
