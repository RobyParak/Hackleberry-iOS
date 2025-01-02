//
//  ErrorHandler.swift
//  Hackleberry
//

import Foundation

class ErrorHandler {

    static func handleNetworkError(statusCode: Int?, error: Error?, data: Data? = nil) -> NetworkError {
        if let statusCode = statusCode {
            let message = extractMessage(from: data)
            
            switch statusCode {
            case 400...499:
                return .serverError(statusCode: statusCode, message: message ?? "Client error occurred.")
            case 500...599:
                return .serverError(statusCode: statusCode, message: message ?? "Server error occurred.")
            default:
                break
            }
        }
        
        if let error = error as? DecodingError {
            return .decodingError
        } else if error != nil {
            return .unknownError
        }
        
        return .unknownError
    }

    private static func extractMessage(from data: Data?) -> String? {
        guard let data = data else { return nil }
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
               let message = json["message"] as? String {
                return message
            }
        } catch {
            return nil
        }
        
        return nil
    }
}
