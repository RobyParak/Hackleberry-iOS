//
//  ProfanityChecker.swift
//  Hackleberry
//
import Foundation

class ProfanityChecker {
    func containsProfanity(_ text: String, completion: @escaping (Bool?, Error?) -> Void) {
        let urlString = "https://www.purgomalum.com/service/containsprofanity?text=\(text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
        guard let url = URL(string: urlString) else {
            completion(nil, NetworkError.invalidUrl)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(nil, error)
                return
            }

            guard let data = data, let responseString = String(data: data, encoding: .utf8) else {
                completion(nil, NetworkError.invalidResponse)
                return
            }

            completion(responseString.lowercased() == "true", nil)
        }.resume()
    }
}
