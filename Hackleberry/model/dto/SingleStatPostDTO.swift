//
//  SingleStatPostDTO.swift
//  Hackleberry
//
import Foundation

struct SingleStatPostDTO: Codable {
    let exerciseId: UUID
    var isExerciseCompleted: Bool
    var numberOfAnswersCorrect: Int
    var numberOfAnswersIncorrect: Int
}
