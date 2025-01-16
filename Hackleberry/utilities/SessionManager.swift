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
    
    private let service = "hackleberry.service"
    private let account = "userAccount"
    
    private init() {
        // Attempt to load the stored JWT from Keychain
        if let storedToken = retrieveTokenFromKeychain() {
            self.jwtToken = storedToken
            self.isLoggedIn = true
        }
    }
    
    func logIn(jwtToken: String) {
        self.jwtToken = jwtToken
        self.isLoggedIn = true
        saveTokenToKeychain(jwtToken: jwtToken)
    }
    
    func logOut() {
        self.jwtToken = nil
        self.isLoggedIn = false
        clearKeychain()
        print("User logged out due to invalid token.")
    }
    
    func isTokenValid() -> Bool {
        guard let payload = decodeJWT(), let exp = payload["exp"] as? Double else { return false }
        let expirationDate = Date(timeIntervalSince1970: exp)
        return Date() < expirationDate
    }
    
    func validateSession() {
        if !isTokenValid() {
            logOut()
        }
    }
    
    private func saveTokenToKeychain(jwtToken: String) {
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
    
    private func retrieveTokenFromKeychain() -> String? {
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
    
    private func clearKeychain() {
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
