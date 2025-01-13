//
//  RegistrationViewModel.swift
//  Hackleberry
//
import Foundation

final class RegistrationViewModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var nickName: String = ""
    @Published var email: String = ""
    @Published var studentNumber: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var registrationSuccess: Bool = false
    
    private let profanityChecker = ProfanityChecker()
    private let authService: AuthService
    
    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }
    
    var isFormValid: Bool {
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        isValidEmail(email) &&
        !password.isEmpty &&
        !confirmPassword.isEmpty
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }
    
    func register() {
        guard isFormValid else {
            errorMessage = "Please fill all mandatory fields correctly."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        let nicknameToCheck = nickName.isEmpty ? firstName : nickName
        
        validateNicknameAndProceed(nickname: nicknameToCheck) { [weak self] isValid in
            guard isValid else { return }
            
            let dto = RegisterStudentDTO(
                email: self?.email ?? "",
                password: self?.password ?? "",
                confirmPassword: self?.confirmPassword ?? "",
                firstName: self?.firstName ?? "",
                lastName: self?.lastName ?? "",
                studentNumber: self?.studentNumber ?? "",
                nickName: nicknameToCheck
            )
            
            self?.authService.register(dto: dto) { [weak self] result in
                DispatchQueue.main.async {
                    self?.isLoading = false
                    switch result {
                    case .success:
                        self?.registrationSuccess = true
                    case .failure(let error):
                        if let networkError = error as? NetworkError {
                            self?.errorMessage = networkError.localizedDescription
                        } else {
                            self?.errorMessage = error.localizedDescription
                        }
                    }
                }
            }
        }
    }
    
    private func validateNicknameAndProceed(nickname: String, completion: @escaping (Bool) -> Void) {
        checkProfanities(nickname) { [weak self] containsProfanity, errorMessage in
            DispatchQueue.main.async {
                if let errorMessage = errorMessage {
                    self?.isLoading = false
                    self?.errorMessage = errorMessage
                    completion(false)
                } else if containsProfanity {
                    self?.isLoading = false
                    self?.errorMessage = "The nickname contains inappropriate content."
                    completion(false)
                } else {
                    completion(true)
                }
            }
        }
    }
    
    private func checkProfanities(_ nickname: String, completion: @escaping (Bool, String?) -> Void) {
        profanityChecker.containsProfanity(nickname) { containsProfanity, error in
            if let error = error {
                completion(false, "Profanity check failed: \(error.localizedDescription)")
                return
            }
            
            completion(containsProfanity ?? false, nil)
        }
    }
}
