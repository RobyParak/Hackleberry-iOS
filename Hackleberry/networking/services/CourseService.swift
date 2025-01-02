//
//  CourseService.swift
//  Hackleberry
//

import Foundation

class CourseService: CourseServiceApi {
    private let baseUrl: String // may need to change this later
    private let networkClient: NetworkClient

    init(baseUrl: String = NetworkConfig.shared.baseUrl, networkClient: NetworkClient = NetworkClient()) {
        self.baseUrl = baseUrl
        self.networkClient = networkClient
    }

    func getCourses(completion: @escaping (Result<[CourseResponseDTO], Error>) -> Void) {
        guard let url = URL(string: "\(baseUrl)courses") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        networkClient.performRequest(endpoint: url.absoluteString, method: "GET", completion: completion)
    }
}
