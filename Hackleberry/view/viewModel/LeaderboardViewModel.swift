//
//  LeaderboardViewModel.swift
//  Hackleberry
//
import SwiftUI

class LeaderboardViewModel: ObservableObject {
    @Published var students: [Student] = []

    init(courseID: UUID) {
        fetchLeaderboard(for: courseID)
    }

    func fetchLeaderboard(for courseID: UUID) {
        // Simulate API call with the given courseID
        // Placeholder data for demonstration
        let apiStudents = [
            Student(id: UUID(), firstName: "Joshua", lastName: "Andrea", email: "joshua@example.com", nickname: "Josh", studentNumber: "350"),
            Student(id: UUID(), firstName: "David", lastName: "Lee", email: "david@example.com", nickname: "Dave", studentNumber: "325"),
            Student(id: UUID(), firstName: "Bijay", lastName: "Sapkota", email: "bijay@example.com", nickname: nil, studentNumber: "300"),
            Student(id: UUID(), firstName: "Vedat", lastName: "Turk", email: "vedat@example.com", nickname: nil, studentNumber: "275"),
            Student(id: UUID(), firstName: "Sara", lastName: "Eftekhar Azam", email: "sara@example.com", nickname: "Sara", studentNumber: "250")
        ]

        // Sort students by XP in descending order (use studentNumber as a proxy for XP)
        self.students = apiStudents.sorted {
            (Int($0.studentNumber ?? "0") ?? 0) > (Int($1.studentNumber ?? "0") ?? 0)
        }
    }
}
