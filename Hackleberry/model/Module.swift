//
//  Module.swift
//  Hackleberry
//

struct Module {
    let id: String
    let name: String
    let courseId: String
    let order: Int
    let topics: [Topic]
    
    init(id: String, name: String, courseId: String, order: Int, topics: [Topic]) {
        self.id = id
        self.name = name
        self.courseId = courseId
        self.order = order
        self.topics = topics
    }
}



