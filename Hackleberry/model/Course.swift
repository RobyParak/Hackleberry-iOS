//
//  Course.swift
//  Hackleberry
//
import Foundation

struct Course: Codable, Identifiable {
    let id: UUID
    let name: String
    let programmingLanguage: String
    let teacherId: String
    let moduleIds: [UUID]
    
    static func mapCourse(from dto: CourseResponseDTO) -> Course {
        let mappedModuleIds = dto.moduleIds.compactMap { UUID(uuidString: $0) }
        return Course(
            id: UUID(uuidString: dto.id) ?? UUID(),
            name: dto.name,
            programmingLanguage: dto.programmingLanguage,
            teacherId: dto.teacherId,
            moduleIds: mappedModuleIds
        )
    }
}
