//
//  StudentStatResponseDTO.swift
//  Hackleberry
//
import Foundation

struct StudentStatResponseDTO: Codable {
    let studentId: UUID
    var totalNumberOfAnswersCorrect: Int
    var totalNumberOfAnswersIncorrect: Int
    var totalNumberOfExercisesCompleted: Int
    var totalXP: Int
    var level: Int
    var XPToNextLevel: Int
    var streakNumber: Int
    var streakFreezeAvailable: Bool
    var lastStreakDay: Date
}
