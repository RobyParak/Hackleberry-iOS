//
//  AchievementType.swift
//  Hackleberry
//
import Foundation

enum AchievementType: String, Codable {
    case streak = "Streak"
    case progress = "Progress"
    case mastery = "Mastery"
    case competition = "Competition"
    case weekendWarrior = "WeekendWarrior"
}
