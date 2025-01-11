//
//  NetworkClient.swift
//  Hackleberry
//
import Foundation

class NetworkClient {
    private let session: URLSession
    private let baseUrl: String

    init(session: URLSession = .shared, baseUrl: String = NetworkConfig.shared.baseUrl) {
        self.session = session
        self.baseUrl = baseUrl
    }

    func createUrl(for endpoint: String) -> URL? {
        return URL(string: baseUrl + endpoint)
    }

    func performRequest<T: Decodable>(request: URLRequest, completion: @escaping (Result<T, Error>) -> Void) {
        let task = session.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Network error: \(error.localizedDescription)")
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                print("Invalid response: Not an HTTP response")
                completion(.failure(NetworkError.invalidResponse))
                return
            }

            print("HTTP Status Code: \(httpResponse.statusCode)")

            guard (200...299).contains(httpResponse.statusCode) else {
                let message: String? = {
                    if let data = data, let responseBody = String(data: data, encoding: .utf8) {
                        print("Response Body: \(responseBody)")
                        return responseBody
                    }
                    return nil
                }()
                completion(.failure(NetworkError.serverError(statusCode: httpResponse.statusCode, message: message)))
                return
            }

            guard let data = data else {
                print("No data received for a successful HTTP status code")
                if T.self == EmptyResponse.self {
                    completion(.success(EmptyResponse() as! T))
                } else {
                    completion(.failure(NetworkError.noData))
                }
                return
            }

            do {
                let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                // Fallback: If decoding fails but HTTP status is in the 200 range, treat it as a success for T == EmptyResponse
                print("Network Client - Decoding error: \(error.localizedDescription)")
                if T.self == EmptyResponse.self {
                    completion(.success(EmptyResponse() as! T))
                } else {
                    completion(.failure(NetworkError.decodingError))
                }
            }
        }
        task.resume()
    }
}
