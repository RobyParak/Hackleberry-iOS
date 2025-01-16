//
//  LeaderboardView.swift
//  Hackleberry
//
import SwiftUI

struct LeaderboardView: View {
    let courseId: UUID
    @StateObject var viewModel: LeaderboardViewModel
    @Environment(\.presentationMode) var presentationMode // For navigation back logic

   // let loggedInEmail: String // Pass the logged-in user's email for identification

    var body: some View {
        VStack(spacing: 14) {
            // Header
            ZStack {
                Image("leaderboard")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .offset(y: 10) // Moving the image slightly down

                HStack {
                    Button(action: {
                        // Navigate back
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.headline)
                            .padding()
                    }
                    Spacer()
                }
            }
            .padding(.horizontal)

            // Title
            VStack(spacing: 10) {
                Text("Leaderboards")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundColor(Theme.white)
                //get coursename from previous view.
                Text("Course placeholder")
                    .font(.headline)
                    .foregroundColor(Theme.white)
            }
            .padding()
            // Logged-In Student Placement
            VStack(alignment: .leading, spacing: 14) {
                Divider()
                    .background(Theme.darkerWhite)
                
                Text("Your Placement")
                    .font(.body)
                    .foregroundColor(Theme.white)
                    .frame(maxWidth: .infinity, alignment: .center)

                if let loggedInStudent = getLoggedInStudent() {
                    LeaderboardRowView(
                        rank: getStudentRank(for: loggedInStudent),
                        name: loggedInStudent.nickname,
                        xp: "\(loggedInStudent.studentNumber ?? "0") XP",
                        medal: nil
                    )
                    .padding(.vertical, 8)
                } else {
                    Text("No data available for your placement.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.leading)
                }

                Divider()
                    .background(Theme.darkerWhite)
            }
            .padding(.horizontal)

            // Full Leaderboard
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(Array(viewModel.students.enumerated()), id: \.1.id) { index, student in
                        LeaderboardRowView(
                            rank: index + 1,
                            name: student.nickname,
                            xp: "\(student.studentNumber ?? "0") XP",
                            medal: medal(for: index)
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
        .applyHackleberryTheme()
        .navigationBarBackButtonHidden(true) // Disable back navigation
    }

    func getStudentRank(for student: Student) -> Int {
        if let index = viewModel.students.firstIndex(where: { $0.email == student.email }) {
            return index + 1 // Convert zero-based index to rank
        }
        return 0
    }

    // TODO complete this once the logged in part has been added
    func getLoggedInStudent() -> Student? {
        return viewModel.students.first { $0.email == "loggedInEmail" }
    }

    func medal(for index: Int) -> String? {
        switch index {
        case 0: return "gold_medal"
        case 1: return "silver_medal"
        case 2: return "bronze_medal"
        default: return nil
        }
    }
}

struct LeaderboardRowView: View {
    let rank: Int
    let name: String
    let xp: String
    let medal: String?

    var body: some View {
        HStack {
            // Display Medal or Rank
            if let medal = medal {
                Image(medal)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .padding(.leading, 24)
            } else {
                Text("  \(rank)")
                    .font(.headline)
                    .foregroundColor(Theme.white)
                    .padding(.leading, 24)
            }

            Spacer()

            // Student Nickname
            Text(name)
                .font(.body)
                .foregroundColor(Theme.white)

            Spacer()
            Spacer()

            // XP
            Text(xp)
                .font(.subheadline)
                .foregroundColor(Theme.darkerWhite)
                .padding(.horizontal)
        }
        .padding(.vertical, 8)
    }
}

struct LeaderboardView_Previews: PreviewProvider {
    static var previews: some View {
        LeaderboardView(courseId: UUID(),viewModel: LeaderboardViewModel(courseId: UUID()))
    }
}
