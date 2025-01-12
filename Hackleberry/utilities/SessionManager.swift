//
//  SessionManager.swift
//  Hackleberry
//
import Foundation

class SessionManager: ObservableObject {
    @Published var jwtToken: String?
    @Published var isLoggedIn: Bool = false

    static let shared = SessionManager() // Singleton

    private init() {}

    func logIn(jwtToken: String) {
        self.jwtToken = jwtToken
        self.isLoggedIn = true
        saveTokenToKeychain(jwtToken: jwtToken)
    }

    func logOut() {
        self.jwtToken = nil
        self.isLoggedIn = false
        clearKeychain()
    }

    private func saveTokenToKeychain(jwtToken: String) {
        // Save JWT token to secure storage
    }

    private func clearKeychain() {
        // Clear stored JWT token from secure storage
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
