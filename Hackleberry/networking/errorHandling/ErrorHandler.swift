//
//  ErrorHandler.swift
//  Hackleberry
//
import Foundation

// Handles and maps errors from networking operations
class ErrorHandler {
 
    static func handleNetworkError(statusCode: Int?, error: Error?) -> NetworkError {
        if let statusCode = statusCode {
            switch statusCode {
            case 400...499:
                return .serverError(statusCode: statusCode)
            case 500...599:
                return .serverError(statusCode: statusCode)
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
}


