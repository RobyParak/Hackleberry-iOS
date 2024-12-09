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
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID(uuidString: try container.decode(String.self, forKey: .id)) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.courseId = UUID(uuidString: try container.decode(String.self, forKey: .courseId)) ?? UUID()
        self.order = try container.decode(Int.self, forKey: .order)
        let topicIdStrings = try container.decode([String].self, forKey: .topicIds)
        self.topicIds = topicIdStrings.compactMap { UUID(uuidString: $0) }
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id.uuidString, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(courseId.uuidString, forKey: .courseId)
        try container.encode(order, forKey: .order)
        try container.encode(topicIds.map { $0.uuidString }, forKey: .topicIds)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case courseId
        case order
        case topicIds
    }
}
