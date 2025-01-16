//
//  StudentAchievementsResponseDTO.swift
//  Hackleberry
//
import Foundation

struct StudentAchievementsResponseDTO: Codable {
    let studentId: UUID
    let achievements: [AchievementDetails]
}
