//
//  QuestionService.swift
//  Hackleberry
//

import Foundation

class QuestionService: QuestionServiceApi {
    private let baseUrl: String
    private let networkClient: NetworkClient

    init(baseUrl: String = NetworkConfig.shared.baseUrl, networkClient: NetworkClient = NetworkClient()) {
        self.baseUrl = baseUrl
        self.networkClient = networkClient
    }

    func getExtraQuestions(by exerciseId: String, completion: @escaping (Result<[QuestionBaseDTO], Error>) -> Void) {
        let endpoint = "exercises/\(exerciseId)/extra-questions"

        guard let url = URL(string: "\(baseUrl)\(endpoint)") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        guard let token = SessionManager.shared.jwtToken else {
            completion(.failure(NetworkError.unauthorized))
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        networkClient.performRequest(request: request, completion: completion)
    }

    func getQuestions(by exerciseId: String, completion: @escaping (Result<[QuestionBaseDTO], Error>) -> Void) {
        let endpoint = "exercises/\(exerciseId)/questions"

        guard let url = URL(string: "\(baseUrl)\(endpoint)") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        guard let token = SessionManager.shared.jwtToken else {
            completion(.failure(NetworkError.unauthorized))
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        networkClient.performRequest(request: request, completion: completion)
    }
}
