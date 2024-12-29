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
            self.student = Student(id: "123456", firstName: "Tudor", lastName: "Nosca", email: "tudor@example.com")
            
            if let student = self.student {
                self.checkGroupMembership(for: student)
            }
        }
    }
    
    private func checkGroupMembership(for student: Student) {
        if let group = student.group {
            // Student is part of a group
            self.isPartOfGroup = true
            fetchCourses(forGroupID: group.id)
        } else {
            // Student is not part of a group
            self.isPartOfGroup = false
        }
    }
    
    func fetchCourses(forGroupID groupID: String) {
        // Add API call logic here to fetch courses for the given group ID
        print("Fetching courses for group ID: \(groupID)")
    }
    
    // Static methods for previews
    static func previewWithGroup() -> LandingPageViewModel {
        let mockGroup = StudentGroup(id: "group1", name: "Mock Group", teacherId: "098423")
        let mockStudent = Student(
            id: "1",
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            group: mockGroup
        )
        return LandingPageViewModel(student: mockStudent, isPartOfGroup: true)
    }
    
    static func previewWithoutGroup() -> LandingPageViewModel {
        let mockStudent = Student(
            id: "2",
            firstName: "Tudor",
            lastName: "Mock",
            email: "tudor.mock@example.com",
            group: nil
        )
        return LandingPageViewModel(student: mockStudent, isPartOfGroup: false)
    }
}
