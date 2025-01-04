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
    
    var isFormValid: Bool {
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        password == confirmPassword
    }
    
    func register() {
        // Registration logic here
    }
}
