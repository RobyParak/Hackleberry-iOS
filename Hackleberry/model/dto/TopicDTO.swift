//
//  TopicDTO.swift
//  Hackleberry
//
import Foundation

struct TopicRequestDTO: Codable {
    let name: String
    let moduleId: String
    let order: Int
}

struct TopicResponseDTO: Codable {
    let id: String
    let name: String
    let moduleId: String
    let order: Int
    let exerciseIds: [String]
}
