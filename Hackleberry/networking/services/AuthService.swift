//
//  AuthService.swift
//  Hackleberry
//

import Foundation

class AuthService {
    private let networkClient: NetworkClient

    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }

    func registerStudent(dto: RegisterStudentDTO, completion: @escaping (Result<RegisterStudentDTO, Error>) -> Void) {
        let endpoint = "/auth/register"
        
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let jsonData = try JSONEncoder().encode(dto)
            request.httpBody = jsonData
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request, completion: completion)
    }
    
    func login(email: String, password: String, completion: @escaping (Result<LoginResponseDTO, Error>) -> Void) {
        let endpoint = "/connect/token"
        
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        let body = [
            "email": email,
            "password": password
        ]
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: body, options: [])
            request.httpBody = jsonData
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request, completion: completion)
    }
}
