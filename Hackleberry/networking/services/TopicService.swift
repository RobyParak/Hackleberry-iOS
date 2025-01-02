//
//  TopicService.swift
//  Hackleberry
//

import Foundation

class TopicService: TopicServiceApi {
    private let baseUrl: String
    private let networkClient: NetworkClient

    init(baseUrl: String = NetworkConfig.shared.baseUrl, networkClient: NetworkClient = NetworkClient()) {
        self.baseUrl = baseUrl
        self.networkClient = networkClient
    }

    func getTopics(for moduleId: String, completion: @escaping (Result<[TopicResponseDTO], Error>) -> Void) {
        let endpoint = "modules/\(moduleId)/topics"

        guard let url = URL(string: "\(baseUrl)\(endpoint)") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        networkClient.performRequest(endpoint: url.absoluteString, method: "GET", completion: completion)
    }
}
