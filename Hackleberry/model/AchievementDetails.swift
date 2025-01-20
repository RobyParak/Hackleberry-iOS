//
//  AchievementDetailsDTO.swift
//  Hackleberry
//
import Foundation

struct AchievementDetails: Codable {
    let name: String
    let description: String
    let fileUrl: String // Updated to match the API response

    private enum CodingKeys: String, CodingKey {
        case name, description, fileUrl = "fileUrl"
    }
}
