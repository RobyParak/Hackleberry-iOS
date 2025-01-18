//
//  SessionManager.swift
//  Hackleberry
//

import Foundation
import Security

class SessionManager: ObservableObject {
    @Published var jwtToken: String?
    @Published var isLoggedIn: Bool = false
    
    static let shared = SessionManager() // Singleton
    private let authService: AuthService
    private let service = "hackleberry.service"
    private let jwtAccount = "jwtAccount"
    private let refreshTokenAccount = "refreshTokenAccount"
    
    private init() {
        self.jwtToken = nil
        self.isLoggedIn = false
        self.authService = AuthService()
        if let storedToken = retrieveTokenFromKeychain(account: jwtAccount) {
            self.jwtToken = storedToken
            self.isLoggedIn = true
        }
    }
    
    func logIn(jwtToken: String, refreshToken: String) {
        self.jwtToken = jwtToken
        self.isLoggedIn = true
        saveTokenToKeychain(jwtToken: jwtToken, account: jwtAccount)
        saveTokenToKeychain(jwtToken: refreshToken, account: refreshTokenAccount)
    }
    
    func logOut() {
        self.jwtToken = nil
        self.isLoggedIn = false
        clearKeychain(account: jwtAccount)
        clearKeychain(account: refreshTokenAccount)
        print("User logged out.")
    }
    
    func isTokenValid() -> Bool {
        guard let payload = decodeJWT(), let exp = payload["exp"] as? Double else { return false }
        let expirationDate = Date(timeIntervalSince1970: exp)
        return Date() < expirationDate
    }
    
    func validateSession(completion: @escaping () -> Void) {
        if isTokenValid() {
            completion()
        } else if let refreshToken = retrieveTokenFromKeychain(account: refreshTokenAccount) {
            refreshAccessToken(refreshToken: refreshToken, completion: completion)
        } else {
            logOut()
        }
    }
    
    private func refreshAccessToken(refreshToken: String, completion: @escaping () -> Void) {
        guard let userId = getStudentID() else {
            print("Error: Unable to retrieve user ID for token refresh.")
            logOut()
            return
        }

        authService.refreshToken(refreshToken: refreshToken, userId: userId) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.logIn(jwtToken: response.accessToken, refreshToken: response.refreshToken)
                    print("Token refresh successful. New JWT and refresh token stored.")
                    completion()
                case .failure(let error):
                    print("Failed to refresh token: \(error.localizedDescription)")
                    self.logOut()
                }
            }
        }
    }

    private func saveTokenToKeychain(jwtToken: String, account: String) {
        let data = jwtToken.data(using: .utf8)!
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account,
            kSecValueData: data,
            kSecAttrAccessible: kSecAttrAccessibleWhenUnlocked
        ] as CFDictionary
        
        SecItemDelete(query) // Remove existing item if any
        SecItemAdd(query, nil)
    }
    
    private func retrieveTokenFromKeychain(account: String) -> String? {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account,
            kSecReturnData: true,
            kSecMatchLimit: kSecMatchLimitOne
        ] as CFDictionary
        
        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query, &dataTypeRef)
        
        if status == errSecSuccess, let data = dataTypeRef as? Data {
            return String(data: data, encoding: .utf8)
        }
        return nil
    }
    
    private func clearKeychain(account: String) {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: service,
            kSecAttrAccount: account
        ] as CFDictionary
        
        SecItemDelete(query)
    }
    
    func decodeJWT() -> [String: Any]? {
        guard let jwtToken = jwtToken else { return nil }
        let segments = jwtToken.split(separator: ".")
        guard segments.count == 3 else { return nil }
        var payloadSegment = String(segments[1])
        
        payloadSegment = payloadSegment
            .replacingOccurrences(of: "-", with: "+")
            .replacingOccurrences(of: "_", with: "/")
        while payloadSegment.count % 4 != 0 {
            payloadSegment.append("=") // Add padding
        }
        
        guard let payloadData = Data(base64Encoded: payloadSegment) else {
            print("Failed to decode Base64 payload.")
            return nil
        }
        
        do {
            let json = try JSONSerialization.jsonObject(with: payloadData, options: [])
            return json as? [String: Any]
        } catch {
            print("Failed to decode JWT payload: \(error.localizedDescription)")
            return nil
        }
    }
    
    func getStudentID() -> String? {
        guard let payload = decodeJWT() else { return nil }
        return payload["sub"] as? String
    }
}
