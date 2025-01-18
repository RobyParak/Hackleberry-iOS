//
//  AuthService.swift
//  Hackleberry
//

import Foundation

class AuthService: AuthServiceAPI {
    private let networkClient: NetworkClient
    private let authPath = "auth/"
    
    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    func login(email: String, password: String, completion: @escaping (Result<LoginResponseDTO, Error>) -> Void) {
        let endpoint = "\(authPath)login"
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["email": email, "password": password]
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        networkClient.performRequest(request: request) { (result: Result<LoginResponseDTO, Error>) in
            switch result {
            case .success(let response):
                print("Login successful")
                completion(.success(response))
            case .failure(let error):
                print("Login failed with error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
    
    func register(dto: RegisterStudentDTO, completion: @escaping (Result<Void, Error>) -> Void) {
        let endpoint = "\(authPath)register"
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
            print("Encoding Error: \(error.localizedDescription)")
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<EmptyResponse, Error>) in
            switch result {
            case .success:
                print("Registration successful")
                completion(.success(()))
            case .failure(let error):
                print("Registration failed with error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
    
    func logout(userId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        let endpoint = "\(authPath)logout"
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["userId": userId]
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<EmptyResponse, Error>) in
            completion(result.map { _ in () })
        }
    }
    
    func forgotPassword(email: String, completion: @escaping (Result<Void, Error>) -> Void) {
        let endpoint = "\(authPath)forgot-password"
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["email": email]
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<EmptyResponse, Error>) in
            completion(result.map { _ in () })
        }
    }
    
    func refreshToken(refreshToken: String, userId: String, completion: @escaping (Result<LoginResponseDTO, Error>) -> Void) {
        let endpoint = "\(authPath)refresh"
        guard let url = networkClient.createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Add both refreshToken and userId to the body
        let body = ["refreshToken": refreshToken, "userId": userId]
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<LoginResponseDTO, Error>) in
            switch result {
            case .success(let response):
                print("Token refresh successful")
                completion(.success(response))
            case .failure(let error):
                print("Token refresh failed with error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
}
