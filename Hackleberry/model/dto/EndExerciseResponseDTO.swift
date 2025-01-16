//
//  EndExerciseResponseDTO.swift
//  Hackleberry
//
import Foundation

struct EndExerciseResponseDTO: Codable {
    let studentId: UUID
    let xpGained: Int
    let level: Int
    let xpToNextLevel: Int
    let streakMultiplier: Double
    let Achievement: AchievementDetails?
}
