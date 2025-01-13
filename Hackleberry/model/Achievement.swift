//
//  Achievement.swift
//  Hackleberry
//
//
import Foundation

struct Achievement: Codable {
    var name: String
    var description: String?
    var type: AchievementType

    init(name: String, description: String? = nil, type: AchievementType) {
        self.name = name
        self.description = description
        self.type = type
    }
}
