//
//  ModuleDTO.swift
//  Hackleberry
//
import Foundation

struct ModuleRequestDTO: Codable {
    let name: String
    let courseId: String
    let order: Int
    let topicIds: [String]
    let isLocked: Bool
}

struct ModuleResponseDTO: Codable {
    let id: String
    let name: String
    let courseId: String
    let order: Int
    let topicIds: [String]
    let isLocked: Bool
}
