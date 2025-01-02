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
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        networkClient.performRequest(request: request, completion: completion)
    }
}
