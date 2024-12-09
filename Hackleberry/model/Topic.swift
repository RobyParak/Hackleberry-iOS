//
//  Topic.swift
//  Hackleberry
//
import Foundation

struct Topic: Codable {
    let id: UUID
    let name: String
    let moduleId: UUID
    let order: Int
    let exerciseIds: [UUID]
    
    // Static mapping function
      static func mapTopic(from dto: TopicResponseDTO) -> Topic {
          Topic(
              id: UUID(uuidString: dto.id) ?? UUID(),
              name: dto.name,
              moduleId: UUID(uuidString: dto.moduleId) ?? UUID(),
              order: dto.order,
              exerciseIds: dto.exerciseIds.compactMap { UUID(uuidString: $0) }
          )
      }
}
