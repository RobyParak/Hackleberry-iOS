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
        endpoint: String,
        method: String = "GET",
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        guard let url = createUrl(for: endpoint) else {
            completion(.failure(NetworkError.invalidUrl))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = method

        let task = session.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(NetworkError.invalidResponse))
                return
            }

            guard let data = data else {
                completion(.failure(NetworkError.noData))
                return
            }

            do {
                let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                completion(.failure(NetworkError.decodingError))
            }
        }
        task.resume()
    }
}

