//
//  LoginResponseDTO.swift
//  Hackleberry
//
//
import Foundation

struct LoginResponseDTO: Codable {
    let accessToken: String
    let refreshToken: String 
}
