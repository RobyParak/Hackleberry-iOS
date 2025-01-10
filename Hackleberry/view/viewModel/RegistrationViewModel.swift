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
    
    private func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[0-9])(?=.*[!@#$%^&*(),.?\":{}|<>]).{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    
    func register() {
        guard isFormValid else {
            errorMessage = "Please fill all mandatory fields correctly."
            return
        }
        
        guard password == confirmPassword else {
            errorMessage = "Passwords do not match."
            return
        }
        
        guard isValidPassword(password) else {
            errorMessage = "Password must be at least 8 characters long, contain a number, and a special symbol."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        let dto = RegisterStudentDTO(
            email: email,
            password: password,
            firstName: firstName,
            lastName: lastName,
            studentNumber: studentNumber,
            nickName: nickName.isEmpty ? firstName : nickName
        )
        
        authService.register(dto: dto) { [weak self] result in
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
