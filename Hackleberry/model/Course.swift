//
//  Course.swift
//  Hackleberry
//
import Foundation

struct Course: Codable {
    let id: UUID
    let name: String
    let programmingLanguage: String
    let teacherId: String
    let moduleIds: [UUID]
    
    // Static mapping function
    static func mapCourse(from dto: CourseResponseDTO) -> Course {
        Course(
            id: UUID(uuidString: dto.id) ?? UUID(),
            name: dto.name,
            programmingLanguage: dto.programmingLanguage,
            teacherId: dto.teacherId,
            moduleIds: dto.moduleIds.compactMap { UUID(uuidString: $0) }
        )
    }
}
