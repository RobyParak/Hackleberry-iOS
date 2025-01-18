//
//  StudentService.swift
//  Hackleberry
//
import Foundation

class StudentService: StudentServiceApi {
    private let networkClient: NetworkClient
    
    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    func fetchStudentById(id: UUID, completion: @escaping (Result<Student, Error>) -> Void) {
        // Validate session and ensure token is refreshed if necessary
        SessionManager.shared.validateSession {
            guard let token = SessionManager.shared.jwtToken else {
                print("Error: Unauthorized - Token is still missing after validation.")
                completion(.failure(NetworkError.unauthorized))
                return
            }
            
            guard let url = self.networkClient.createUrl(for: "students/\(id.uuidString.lowercased())") else {
                print("Error: Invalid URL for student ID: \(id)")
                completion(.failure(NetworkError.invalidUrl))
                return
            }
            
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization") // Add refreshed token to header
            
            // Log request details
            print("Debug: Fetching student by ID: \(id)")
            print("Debug: Request URL: \(url)")
            print("Debug: Authorization Header Included: \(request.allHTTPHeaderFields?["Authorization"] != nil)")
            
            // Perform the network request
            self.networkClient.performRequest(request: request) { (result: Result<Student, Error>) in
                // Debugging response
                switch result {
                case .success(let student):
                    print("Debug: Successfully fetched student: \(student)")
                case .failure(let error):
                    print("Debug: Failed to fetch student with ID: \(id) - Error: \(error)")
                }
                
                // Pass the result to the original completion handler
                completion(result)
            }
        }
    }

    
    func fetchStudentCourses(id: UUID, completion: @escaping (Result<[Course], Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString)/courses") else {
            print("Error: Invalid URL for student ID: \(id)")
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        // Ensure JWT token is available
        guard let token = SessionManager.shared.jwtToken else {
            print("Error: Unauthorized - Missing JWT token for student ID: \(id)")
            completion(.failure(NetworkError.unauthorized))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        // Log the request details
        print("Debug: Starting request to fetch courses for student ID: \(id)")
        print("Debug: Request URL: \(url)")
        print("Debug: Authorization Header Included: \(request.allHTTPHeaderFields?["Authorization"] != nil)")
        
        // Perform the network request
        networkClient.performRequest(request: request) { (result: Result<[Course], Error>) in
            // Debugging response
            switch result {
            case .success(let courses):
                print("Debug: Successfully fetched \(courses.count) courses for student ID: \(id)")
            case .failure(let error):
                print("Debug: Failed to fetch courses for student ID: \(id) - Error: \(error)")
            }
            
            // Pass the result to the original completion handler
            completion(result)
        }
    }
    
    func updateStudent(id: UUID, student: PutStudentDTO, completion: @escaping (Result<Student, Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString)") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        // Ensure JWT token is available
        guard let token = SessionManager.shared.jwtToken else {
            completion(.failure(NetworkError.unauthorized))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization") // Add token to header
        
        do {
            let jsonData = try JSONEncoder().encode(student)
            request.httpBody = jsonData
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request, completion: completion)
    }
    
    func joinAGroup(joinCode: String, completion: @escaping (Result<Void, Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/join") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }
        
        // Ensure JWT token is available
        guard let token = SessionManager.shared.jwtToken else {
            completion(.failure(NetworkError.unauthorized))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization") // Add token to header
        
        let body = ["joinCode": joinCode]
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: body, options: [])
            request.httpBody = jsonData
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }
        
        networkClient.performRequest(request: request) { (result: Result<Data, Error>) in
            switch result {
            case .success:
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func fetchStudentStats(id: UUID, completion: @escaping (Result<StudentStat, Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString.lowercased())/stats") else {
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
        networkClient.performRequest(request: request) { (result: Result<StudentStatResponseDTO, Error>) in
            switch result {
            case .success(let responseDTO):
                // Map responseDTO to StudentStat
                
                let studentStat = StudentStat(
                    studentId: responseDTO.studentId,
                    totalXP: responseDTO.totalXP,
                    level: responseDTO.level,
                    xpToNextLevel: responseDTO.xPToNextLevel, // Correct capitalization
                    streakNumber: responseDTO.streakNumber,
                    streakFreezeAvailable: responseDTO.streakFreezeAvailable,
                    lastStreakDay: DateFormatter.localizedString(
                        from: responseDTO.lastStreakDay,
                        dateStyle: .medium,
                        timeStyle: .none
                    ), // Format Date to String "yyyy-MM-dd"
                    
                    ///not really need the below but the BE gives it to me anyway ahah
                    totalNumberOfAnswersCorrect: responseDTO.totalNumberOfAnswersCorrect,
                    totalNumberOfAnswersIncorrect: responseDTO.totalNumberOfAnswersIncorrect,
                    totalNumberOfExercisesCompleted: responseDTO.totalNumberOfExercisesCompleted
                )
                completion(.success(studentStat))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func fetchStudentAchievements(id: UUID, completion: @escaping (Result<[AchievementDetails], Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString.lowercased())/achievements") else {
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
        
        networkClient.performRequest(request: request) { (result: Result<StudentAchievementsResponseDTO, Error>) in
            switch result {
            case .success(let responseDTO):
                // Directly use the achievements from the response
                completion(.success(responseDTO.achievements))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
} 
