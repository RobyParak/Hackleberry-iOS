//
//  LandingPageViewModel.swift
//  Hackleberry
//
import Foundation
import Combine

class LandingPageViewModel: ObservableObject {
    @Published var student: Student? = nil
    @Published var isPartOfGroup: Bool? = nil
    
    private let sessionManager: SessionManager
    
    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
    }
    
    func checkStudentStatus() {
        guard let studentID = sessionManager.studentID else {
            self.student = nil
            return
        }
        
        // Simulated API call or logic to fetch group status
        self.student = Student(id: UUID(), firstName: "Example Student", lastName: "lastName", email: "example@email.com", groupIds: [UUID()])
        self.isPartOfGroup = true // Example: Adjust based on API response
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
}
