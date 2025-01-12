//
//  LandingPageViewModel.swift
//  Hackleberry
//
import Foundation
import Combine

class LandingPageViewModel: ObservableObject {
    @Published var student: Student? = nil
    @Published var isPartOfGroup: Bool? = nil
    
    private let studentService = StudentService()
    private let sessionManager: SessionManager
    
    init(sessionManager: SessionManager = SessionManager.shared) {
            self.sessionManager = sessionManager
        }

    func checkStudentStatus() {
        guard let studentIDString = sessionManager.getStudentID(),
              let studentID = UUID(uuidString: studentIDString) else {
            print("Invalid student ID or unable to convert to UUID.")
            return
        }

        studentService.fetchStudentById(id: studentID) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let fetchedStudent):
                    self?.student = fetchedStudent
                    self?.isPartOfGroup = !(fetchedStudent.groupIds?.isEmpty ?? true)
                    print("Student fetched: \(fetchedStudent)")
                case .failure(let error):
                    self?.student = nil
                    self?.isPartOfGroup = nil
                    print("Error fetching student: \(error.localizedDescription)")
                }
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
}
