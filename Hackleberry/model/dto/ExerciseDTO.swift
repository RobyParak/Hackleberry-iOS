//
//  ExerciseDTO.swift
//  Hackleberry
//
import Foundation

struct ExerciseRequestDTO: Codable {
    let order: Int
    let isTopicExam: Bool
    let topicId: String
}

struct ExerciseResponseDTO: Codable {
    let id: String
    let order: Int
    let isTopicExam: Bool
    let topicId: String
}
