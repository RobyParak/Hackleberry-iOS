//
//  NetworkError.swift
//  Hackleberry
//
import Foundation

// possible networking errors:
enum NetworkError: Error {
    case invalidUrl
    case invalidResponse
    case noData
    case decodingError
    case serverError(statusCode: Int)
    case unknownError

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
        case .serverError(let statusCode):
            return "The server returned an error with status code \(statusCode)."
        case .unknownError:
            return "An unknown error occurred."
        }
    }
}


