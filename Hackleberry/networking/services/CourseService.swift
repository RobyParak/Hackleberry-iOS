//
//  CourseService.swift
//  Hackleberry
//

import Foundation

class CourseService: CourseServiceApi {
    private let baseUrl: String // May need to change this later
    private let networkClient: NetworkClient

    init(baseUrl: String = NetworkConfig.shared.baseUrl, networkClient: NetworkClient = NetworkClient()) {
        self.baseUrl = baseUrl
        self.networkClient = networkClient
    }

    func getCourses(for studentId: String, completion: @escaping (Result<[CourseResponseDTO], Error>) -> Void) {
        let endpoint = "students/\(studentId)/courses"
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
