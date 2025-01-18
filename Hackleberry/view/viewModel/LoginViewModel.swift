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
    
    var isFormValid: Bool {
        !email.isEmpty && !password.isEmpty
    }
    
    init(authService: AuthService = AuthService(), sessionManager: SessionManager = .shared) {
        self.authService = authService
        self.sessionManager = sessionManager
    }
    
   func login() {
        guard isFormValid else {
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
                    self.isLoggedIn = true // Only set isLoggedIn to true on success
                    let jwtToken = response.accessToken
                    let refreshToken = response.refreshToken
                    self.sessionManager.logIn(jwtToken: jwtToken, refreshToken: refreshToken)
                case .failure(let error):
                    self.handleError(error)
                }
            }
         }
    }
    
    private func handleError(_ error: Error) {
        if let networkError = error as? NetworkError {
            self.errorMessage = networkError.localizedDescription
        } else {
            self.errorMessage = "An unknown error occurred. Please try again."
        }
        self.showError = true
    }
}
