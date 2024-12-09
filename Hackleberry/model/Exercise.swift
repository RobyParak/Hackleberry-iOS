//
//  Exercise.swift
//  Hackleberry
//
import Foundation

struct Exercise: Codable {
    let id: UUID
    let order: Int
    let isTopicExam: Bool
    let topicId: UUID

    // Static mapping function
    static func mapExercise(from dto: ExerciseResponseDTO) -> Exercise {
        Exercise(
            id: UUID(uuidString: dto.id) ?? UUID(),
            order: dto.order,
            isTopicExam: dto.isTopicExam,
            topicId: UUID(uuidString: dto.topicId) ?? UUID()
        )
    }
}
