//
//  StudentStatResponseDTO.swift
//  Hackleberry
//
import Foundation

struct StudentStatResponseDTO: Codable {
    let studentId: UUID
    let totalNumberOfAnswersCorrect: Int
    let totalNumberOfAnswersIncorrect: Int
    let totalNumberOfExercisesCompleted: Int
    let totalXP: Int
    let level: Int
    let xPToNextLevel: Int
    let streakNumber: Int
    let streakFreezeAvailable: Bool
    let lastStreakDay: Date

    private enum CodingKeys: String, CodingKey {
        case studentId
        case totalNumberOfAnswersCorrect
        case totalNumberOfAnswersIncorrect
        case totalNumberOfExercisesCompleted
        case totalXP
        case level
        case xPToNextLevel = "xpToNextLevel" 
        case streakNumber
        case streakFreezeAvailable
        case lastStreakDay
    }
}

