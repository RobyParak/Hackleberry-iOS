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
    private let sessionManager: SessionManager

    init(authService: AuthService = AuthService(), sessionManager: SessionManager = .shared) {
        self.authService = authService
        self.sessionManager = sessionManager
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
                    
                    // Update SessionManager with login data
                    self.sessionManager.logIn(studentID: response.userId,
                                              jwtToken: response.token,
                                              refreshToken: response.refreshToken)
                case .failure(let error):
                    let networkError = ErrorHandler.handleNetworkError(statusCode: nil, error: error)
                    self.showError = true
                    self.errorMessage = networkError.localizedDescription
                }
            }
        }
    }
}
