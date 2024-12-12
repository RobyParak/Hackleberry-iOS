//
//  CourseRequestDTO.swift
//  Hackleberry
//
import Foundation

struct CourseRequestDTO: Codable {
    let name: String
    let programmingLanguage: String
    let teacherId: String
    let moduleIds: [String]
}

struct CourseResponseDTO: Codable {
    let id: String
    let name: String
    let programmingLanguage: String
    let teacherId: String
    let moduleIds: [String]
}
