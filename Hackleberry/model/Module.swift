//
//  Module.swift
//  Hackleberry
//
import Foundation

struct Module: Codable {
    let id: UUID
    let name: String
    let courseId: UUID
    let order: Int
    let topicIds: [UUID]
    let isLocked: Bool

    // Static mapping function
    static func mapModule(from dto: ModuleResponseDTO) -> Module {
        Module(
            id: UUID(uuidString: dto.id) ?? UUID(),
            name: dto.name,
            courseId: UUID(uuidString: dto.courseId) ?? UUID(),
            order: dto.order,
            topicIds: dto.topicIds.compactMap { UUID(uuidString: $0) },
            isLocked: dto.isLocked 
        )
    }
}
