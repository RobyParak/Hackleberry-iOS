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
    
    func performRequest<T: Decodable>(
        request: URLRequest,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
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

            // Handle empty response body for successful codes (200-299)
            if let data = data, !data.isEmpty {
                do {
                    let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                    completion(.success(decodedResponse))
                } catch {
                    print("Decoding error: \(error.localizedDescription)")
                    completion(.failure(NetworkError.decodingError))
                }
            } else if T.self == EmptyResponse.self {
                // Handle empty body and return EmptyResponse for successful codes
                print("Empty response body for status code \(httpResponse.statusCode)")
                completion(.success(EmptyResponse() as! T))
            } else {
                print("Unexpected empty response body for non-EmptyResponse type")
                completion(.failure(NetworkError.noData))
            }
        }
        task.resume()
    }

}
