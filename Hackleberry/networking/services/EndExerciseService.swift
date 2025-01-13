//
//  EndExerciseService.swift
//  Hackleberry
//
import Foundation

class EndExerciseService {
    private let networkClient: NetworkClient
    private let sessionManager: SessionManager
    
    init(networkClient: NetworkClient = NetworkClient(), sessionManager: SessionManager = .shared) {
        self.networkClient = networkClient
        self.sessionManager = sessionManager
    }
    
    func submitEndExerciseStat(_ stat: EndExerciseStatDTO, completion: @escaping (StudentStatResponseDTO?) -> Void) {
        guard let jwt = sessionManager.jwtToken else {
            print("User is not logged in. JWT token is missing.")
            completion(nil)
            return
        }
        
        guard let studentId = sessionManager.getStudentID() else {
            print("Failed to retrieve student ID from JWT.")
            completion(nil)
            return
        }
        
        let endpoint = "progressionservice/statistics/student/\(studentId)"
        guard let url = networkClient.createUrl(for: endpoint) else {
            print("Invalid URL")
            completion(nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(jwt)", forHTTPHeaderField: "Authorization")
        
        do {
            let requestBody = try JSONEncoder().encode(stat)
            request.httpBody = requestBody
        } catch {
            print("Failed to encode stat: \(error.localizedDescription)")
            completion(nil)
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<StudentStatResponseDTO, Error>) in
            switch result {
            case .success(let response):
                completion(response)
            case .failure(let error):
                print("Failed to submit stat: \(error.localizedDescription)")
                completion(nil)
            }
        }
    }
}
