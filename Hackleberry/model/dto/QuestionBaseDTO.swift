//
//  QuestionBaseDTO.swift
//  Hackleberry
//

struct QuestionBaseDTO: Decodable {
    let id: String
    let questionText: String?
    let codeBlockText: String?
    let explanation: String?
    let questionType: QuestionTypeEnums
    let answerOptions: [AnswerOptionDTO]
}
