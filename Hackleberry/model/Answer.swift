//
//  Answer.swift
//  Hackleberry
//

struct Answer {
    let id: String
    let text: String
    let isCorrect: Bool?
    
    init(id: String, text: String, isCorrect: Bool? = nil) {
        self.id = id
        self.text = text
        self.isCorrect = isCorrect
    }
}


