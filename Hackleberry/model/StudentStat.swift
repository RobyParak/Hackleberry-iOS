//
//  StudentStat.swift
//  Hackleberry
//
import Foundation

struct StudentStat: Codable {
    var studentId: UUID
    var totalXP: Int
    var level: Int
    var xpToNextLevel: Int
    var streakNumber: Int
    var streakFreezeAvailable: Bool
    var lastStreakDay: String // Store as "yyyy-MM-dd"
    var totalNumberOfAnswersCorrect: Int
    var totalNumberOfAnswersIncorrect: Int
    var totalNumberOfExercisesCompleted: Int
}
