//
//  ExerciseServiceApi.swift
//  Hackleberry
//

import Foundation

protocol ExerciseServiceApi {
    // Fetch exercises for a specific topic
    func getExercises(for topicId: String, completion: @escaping (Result<[ExerciseResponseDTO], Error>) -> Void)
}
