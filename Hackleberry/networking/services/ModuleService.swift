//
//  ModuleService.swift
//  Hackleberry
//
import Foundation

class ModuleService: ModuleServiceApi {
    private let baseUrl: String
    private let networkClient: NetworkClient
    
    init(baseUrl: String = NetworkConfig.shared.baseUrl, networkClient: NetworkClient = NetworkClient()) {
        self.baseUrl = baseUrl
        self.networkClient = networkClient
    }
    
    func getModules(for courseId: String, completion: @escaping (Result<[ModuleResponseDTO], Error>) -> Void) {
        let endpoint = "courses/\(courseId)/modules"
        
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
