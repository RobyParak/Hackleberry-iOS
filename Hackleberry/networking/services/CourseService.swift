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

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        networkClient.performRequest(request: request, completion: completion)
    }
}
