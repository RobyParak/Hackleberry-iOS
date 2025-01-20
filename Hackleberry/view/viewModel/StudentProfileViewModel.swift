//
//  StudentProfileViewModel.swift
//  Hackleberry
//

import SwiftUI
import Combine

class StudentProfileViewModel: ObservableObject {
    @Published var errorMessage: String? = nil
    @Published var showError: Bool = false
    @Published var student: Student? = nil
    @Published var studentStats: StudentStat? = nil
    @Published var studentAchivements : [AchievementDetails] = []
    
    private let studentService = StudentService()
    private let profanityChecker = ProfanityChecker()
    private let authService = AuthService()
    
    func loadStudentData(id: UUID) {
        getStudentById(id: id)
        getStudentsStats(id: id)
        getStudentsAchievements(id: id)
    }
    
    func getStudentById(id: UUID) {
        studentService.fetchStudentById(id: id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let fetchedStudent):
                    self?.student = fetchedStudent
                case .failure(let error):
                    self?.student = nil
                    self?.errorMessage = "Error fetching student: \(error.localizedDescription)"
                    self?.showError = true
                    print(self?.errorMessage ?? "Unknown error")
                }
            }
        }
    }
    
    func updateStudentDetails(id: UUID, firstName: String, lastName: String, nickname: String, email: String) {
        // First, check that the nickname is okay:
        checkProfanities(nickname) { [weak self] containsProfanity, errorMessage in
            DispatchQueue.main.async {
                if let errorMessage = errorMessage {
                    self?.showError(message: errorMessage)
                    return
                }
                
                let studentDTO = PutStudentDTO(firstName: firstName, lastName: lastName, nickname: nickname, email: email)
                self?.studentService.updateStudent(id: id, student: studentDTO) { result in
                    DispatchQueue.main.async {
                        switch result {
                        case .success:
                            print("Successfully updated student details")
                            //                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { // tried added some delay to refeshe the UI but it won't work
                            //                                self?.getStudentById(id: id)                        // I left it here to show you my efforts.
                            //                            }
                        case .failure(let error):
                            print("Failed to update student details: \(error.localizedDescription)")
                            self?.showError(message: "Failed to update details: \(error.localizedDescription)")
                        }
                    }
                }
            }
        }
    }
    
    func getStudentsStats(id: UUID) {
        studentService.fetchStudentStats(id: id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let stats):
                    self?.studentStats = stats
                case .failure(let error):
                    self?.studentStats = nil
                    self?.errorMessage = "Error fetching student stats: \(error.localizedDescription)"
                    self?.showError = true
                    print(self?.errorMessage ?? "Unknown error")
                }
            }
        }
    }
    
    func getStudentsAchievements(id: UUID) {
        studentService.fetchStudentAchievements(id: id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let achievements):
                    if achievements.isEmpty {
                        self?.showError(message: "No achievements yet")
                    } else {
                        self?.studentAchivements = achievements
                    }
                case .failure(let error):
                    self?.showError(message: "Error fetching achievements: \(error.localizedDescription)")
                    print(self?.errorMessage ?? "Unknown error")
                }
            }
        }
    }
    
    
    private func showError(message: String) {
        errorMessage = message
        showError = true
    }
    
    private func checkProfanities(_ nickname: String, completion: @escaping (Bool, String?) -> Void) {
        profanityChecker.containsProfanity(nickname) { containsProfanity, error in
            if let error = error {
                completion(false, "Profanity check failed: \(error.localizedDescription)")
                return
            }
            
            // Default to false (no profanity) if `containsProfanity` is nil.
            completion(containsProfanity ?? false, nil)
        }
    }
    
    func logOut(id: UUID) {
        authService.logout(userId: id.uuidString) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    print("Logout successful")
                    SessionManager.shared.logOut()
                case .failure(let error):
                    print("Logout failed: \(error.localizedDescription)")
                    // Optionally handle logout failure gracefully
                    SessionManager.shared.logOut()
                }
            }
        }
    }
}
