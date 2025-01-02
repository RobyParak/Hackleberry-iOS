//
//  LandingPageViewModel.swift
//  Hackleberry
//
import Foundation
import Combine

class LandingPageViewModel: ObservableObject {
    @Published var student: Student? = nil // Holds the student object if logged in
    @Published var isPartOfGroup: Bool? = nil // `nil` indicates loading state

    // Default initializer
    init() {
        checkStudentStatus()
    }

    // Custom initializer for previews
    init(student: Student?, isPartOfGroup: Bool?) {
        self.student = student
        self.isPartOfGroup = isPartOfGroup
    }

    func checkStudentStatus() {
        // Replace this with your actual logic to retrieve the logged-in student
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            // Example student retrieval (replace with actual logic)
            self.student = Student(id: UUID(), firstName: "Tudor", lastName: "Nosca", email: "tudor@example.com", studentNumber: "678459", groupIds: [UUID()])
            
            if let student = self.student {
                self.checkGroupMembership(for: student)
            }
        }
    }

    private func checkGroupMembership(for student: Student) {
        if let groupIds = student.groupIds, !groupIds.isEmpty {
            // Student is part of at least one group
            self.isPartOfGroup = true
            fetchCourses(forGroupIDs: groupIds)
        } else {
            // Student is not part of any group
            self.isPartOfGroup = false
        }
    }

    func fetchCourses(forGroupIDs groupIDs: [UUID]) {
        // Add API call logic here to fetch courses for the given group IDs
        print("Fetching courses for group IDs: \(groupIDs)")
    }

    // Static methods for previews
    static func previewWithGroup() -> LandingPageViewModel {
        let mockGroupID = UUID()
        let mockStudent = Student(
            id: UUID(),
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            groupIds: [mockGroupID]
        )
        return LandingPageViewModel(student: mockStudent, isPartOfGroup: true)
    }

    static func previewWithoutGroup() -> LandingPageViewModel {
        let mockStudent = Student(
            id: UUID(),
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            groupIds: []
        )
        return LandingPageViewModel(student: mockStudent, isPartOfGroup: false)
    }
}
