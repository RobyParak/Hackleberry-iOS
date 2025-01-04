//
//  LoginResponseDTO.swift
//  Hackleberry
//
//

import Foundation

struct LoginResponseDTO: Codable {
    let token: String
    let expiresIn: Int
    let userId: String
    
    enum CodingKeys: String, CodingKey {
        case token
        case expiresIn = "expires_in"
        case userId = "user_id"
    }
}
