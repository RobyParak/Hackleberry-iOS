//
//  TopicServiceApi.swift
//  Hackleberry
//

import Foundation

protocol TopicServiceApi {
    // Fetch topics for a specific module
    func getTopics(for moduleId: String, completion: @escaping (Result<[TopicResponseDTO], Error>) -> Void)
}
