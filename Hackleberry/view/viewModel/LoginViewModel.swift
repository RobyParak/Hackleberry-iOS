//
//  LoginViewModel.swift
//  Hackleberry
//
import Foundation

class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    @Published var isLoggedIn: Bool = false

    private let authService: AuthService

    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }

    func login() {
        guard !email.isEmpty && !password.isEmpty else {
            showError = true
            errorMessage = "Both fields are required."
            return
        }

        authService.login(email: email, password: password) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.showError = false
                    self.errorMessage = ""
                    self.isLoggedIn = true
                    print("Login successful: Token \(response.token)")
                case .failure(let error):
                    let networkError = ErrorHandler.handleNetworkError(statusCode: nil, error: error)
                    self.showError = true
                    self.errorMessage = networkError.localizedDescription
                }
            }
        }
    }
}

