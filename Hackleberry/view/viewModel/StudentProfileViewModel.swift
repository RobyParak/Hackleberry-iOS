//
//  StudentProfileViewModel.swift
//  Hackleberry
//

import SwiftUI
import Combine

class StudentProfileViewModel: ObservableObject {
    @Published var errorMessage: String? = nil
    @Published var showError: Bool = false
    private let studentService = StudentService()
    private let profanityChecker = ProfanityChecker()

    func updateStudentDetails(id: UUID, firstName: String, lastName: String, nickname: String, email: String) {
        //fist we check that the nickname is okay:
        checkProfanities(nickname) { containsProfanity, errorMessage in
             DispatchQueue.main.async {
                 if let errorMessage = errorMessage {
                     self.showError(message: errorMessage)
                     return
                 }
                
                // Proceed with API call
                let studentDTO = PutStudentDTO(firstName: firstName, lastName: lastName, nickname: nickname, email: email)
                self.studentService.updateStudent(id: id, student: studentDTO) { result in
                    DispatchQueue.main.async {
                        switch result {
                        case .success:
                            print("Successfully updated student details")
                        case .failure(let error):
                            self.showError(message: "Failed to update details: \(error.localizedDescription)")
                        }
                    }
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
}
