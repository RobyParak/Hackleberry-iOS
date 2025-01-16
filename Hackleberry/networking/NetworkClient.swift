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
                let decoder = JSONDecoder()
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss" // Matches "2025-01-15T00:00:00"
                decoder.dateDecodingStrategy = .formatted(dateFormatter) // Use custom date decoding strategy

                let decodedResponse = try decoder.decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch let DecodingError.dataCorrupted(context) {
                print("Decoding error: Data corrupted - \(context.debugDescription)")
                print("Context: \(context.codingPath)")
                completion(.failure(NetworkError.decodingError))
            } catch {
                print("Decoding error: \(error.localizedDescription)")
                completion(.failure(NetworkError.decodingError))
            }
        }
        task.resume()
    }
}
