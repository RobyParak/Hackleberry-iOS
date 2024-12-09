//
//  Exercise.swift
//  Hackleberry
//
import Foundation

struct Exercise: Codable {
    let id: UUID
    let order: Int
    let isTopicExam: Bool
    let topicId: UUID
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID(uuidString: try container.decode(String.self, forKey: .id)) ?? UUID()
        self.order = try container.decode(Int.self, forKey: .order)
        self.isTopicExam = try container.decode(Bool.self, forKey: .isTopicExam)
        self.topicId = UUID(uuidString: try container.decode(String.self, forKey: .topicId)) ?? UUID()
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id.uuidString, forKey: .id)
        try container.encode(order, forKey: .order)
        try container.encode(isTopicExam, forKey: .isTopicExam)
        try container.encode(topicId.uuidString, forKey: .topicId)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case order
        case isTopicExam
        case topicId
    }
}
