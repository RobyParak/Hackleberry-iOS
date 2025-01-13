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
}
