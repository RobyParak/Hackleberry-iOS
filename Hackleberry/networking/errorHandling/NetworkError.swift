//
//  NetworkError.swift
//  Hackleberry
//

import Foundation

// Possible networking errors:
enum NetworkError: Error {
    case invalidUrl
    case invalidResponse
    case noData
    case decodingError
    case encodingError
    case serverError(statusCode: Int, message: String?)
    case timeout
    case unknownError
    case unauthorized

    var localizedDescription: String {
        switch self {
        case .invalidUrl:
            return "The URL provided was invalid."
        case .invalidResponse:
            return "The server response was invalid."
        case .noData:
            return "No data was returned by the server."
        case .decodingError:
            return "The data could not be decoded."
        case .encodingError:
            return "The data could not be encoded."
        case .serverError(let statusCode, let message):
            return message ?? "The server returned an error with status code \(statusCode)."
        case .timeout:
            return "The request timed out. Please try again."
        case .unknownError:
            return "An unknown error occurred."
        case .unauthorized:
            return "You are not authorized to access this resource."
        }
    }
}
