//
//  Exercise.swift
//  Hackleberry
//

struct Exercise {
    let id: String
    let order: Int
    let isTopicExam: Bool
    let topicId: String
    let questions: [Question]
    
    init(id: String, order: Int, isTopicExam: Bool, topicId: String, questions: [Question]) {
        self.id = id
        self.order = order
        self.isTopicExam = isTopicExam
        self.topicId = topicId
        self.questions = questions
    }
}

