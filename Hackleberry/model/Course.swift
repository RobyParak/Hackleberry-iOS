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
    
    // Custom initializer for decoding
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let idString = try container.decode(String.self, forKey: .id)
        self.id = UUID(uuidString: idString) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.programmingLanguage = try container.decode(String.self, forKey: .programmingLanguage)
        self.teacherId = try container.decode(String.self, forKey: .teacherId)
        let moduleIdStrings = try container.decode([String].self, forKey: .moduleIds)
        self.moduleIds = moduleIdStrings.compactMap { UUID(uuidString: $0) }
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id.uuidString, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(programmingLanguage, forKey: .programmingLanguage)
        try container.encode(teacherId, forKey: .teacherId)
        try container.encode(moduleIds.map { $0.uuidString }, forKey: .moduleIds)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case programmingLanguage
        case teacherId
        case moduleIds
    }
}
