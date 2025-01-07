//
//  SessionManager.swift
//  Hackleberry
//
import Foundation
import Combine

class SessionManager: ObservableObject {
    @Published var studentID: String?
    @Published var jwtToken: String?
    @Published var refreshToken: String?
    @Published var isLoggedIn: Bool = false

    static let shared = SessionManager() // Singleton

    private init() {}

    func logIn(studentID: String, jwtToken: String, refreshToken: String) {
        self.studentID = studentID
        self.jwtToken = jwtToken
        self.refreshToken = refreshToken
        self.isLoggedIn = true

        saveTokensToKeychain(jwtToken: jwtToken, refreshToken: refreshToken)
    }

    func logOut() {
        self.studentID = nil
        self.jwtToken = nil
        self.refreshToken = nil
        self.isLoggedIn = false

        // Clear tokens from secure storage
        clearTokensFromKeychain()
    }

    func refreshSession(newJwtToken: String) {
        self.jwtToken = newJwtToken
        // Optionally save the updated JWT token in Keychain
        saveTokensToKeychain(jwtToken: newJwtToken, refreshToken: self.refreshToken ?? "")
    }

    // MARK: - Keychain Helpers (placeholder methods)
    private func saveTokensToKeychain(jwtToken: String, refreshToken: String) {
        // Use Keychain to securely store tokens
    }

    private func clearTokensFromKeychain() {
        // Use Keychain to clear stored tokens
    }
}
