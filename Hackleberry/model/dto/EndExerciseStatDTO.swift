//
//  EndExerciseStatDTO.swift
//  Hackleberry
//
import Foundation

struct EndExerciseStatDTO: Codable {
    var exerciseId: UUID
    var isExerciseCompleted: Bool
    var numberOfAnswersCorrect: Int
    var numberOfAnswersIncorrect: Int

    init(
        exerciseId: UUID = UUID(),
        isExerciseCompleted: Bool = false,
        numberOfAnswersCorrect: Int = 0,
        numberOfAnswersIncorrect: Int = 0
    ) {
        self.exerciseId = exerciseId
        self.isExerciseCompleted = isExerciseCompleted
        self.numberOfAnswersCorrect = numberOfAnswersCorrect
        self.numberOfAnswersIncorrect = numberOfAnswersIncorrect
    }
}

