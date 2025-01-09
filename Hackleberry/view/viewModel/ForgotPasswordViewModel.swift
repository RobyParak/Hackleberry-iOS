//
//  ForgotPasswordViewModel.swift
//  Hackleberry
//
import Foundation

class ForgotPasswordViewModel: ObservableObject {
    @Published var email: String = ""
    private let authService: AuthService

    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }

    func sendResetPasswordEmail(completion: @escaping (Result<Void, Error>) -> Void) {
        authService.forgotPassword(email: email) { result in
            DispatchQueue.main.async {
                completion(result)
            }
        }
    }
    var isEmailValid: Bool {
        // Add your email validation logic here
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
}
