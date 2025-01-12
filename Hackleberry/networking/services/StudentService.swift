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
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString.lowercased())") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        print("Fetching from URL: \(url)")
        networkClient.performRequest(request: request, completion: completion)
    }

    func fetchStudentCourses(id: UUID, completion: @escaping (Result<[Course], Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString)/courses") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        networkClient.performRequest(request: request, completion: completion)
    }

    func updateStudent(id: UUID, student: PutStudentDTO, completion: @escaping (Result<Student, Error>) -> Void) {
        guard let url = networkClient.createUrl(for: "students/\(id.uuidString)") else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            let jsonData = try JSONEncoder().encode(student)
            request.httpBody = jsonData
        } catch {
            completion(.failure(NetworkError.encodingError))
            return
        }

        networkClient.performRequest(request: request, completion: completion)
    }
}
