//
//  Question.swift
//  Hackleberry
import Foundation

enum QuestionTypeEnums: String, Decodable {
    case multipleChoice = "MultipleChoice"
    case dropdown = "Dropdown"
    case dragAndDrop = "DragAndDrop"
    case matching = "Matching"
    case trueFalse = "TrueFalse"
}

enum Question: Decodable {
    case multipleChoiceQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String?,
        questionText: String,
        answers: [MCQAnswer],
        type: QuestionTypeEnums
    )
    case trueFalseQuestion(
        id: String,
        questionText: String?,
        codeBlockText: String?,
        explanation: String?,
        answers: [MCQAnswer],
        type: QuestionTypeEnums
    )
    case dropdownQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String,
        options: [MCQAnswer],
        type: QuestionTypeEnums
    )
    case dragAndDropQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String?,
        questionText: String,
        answers: [MCQAnswer],
        type: QuestionTypeEnums
    )
    case matchingQuestion(
        id: String,
        explanation: String?,
        leftColumnTitle: String,
        rightColumnTitle: String,
        leftColumn: [MatchingLeftColumnQuestion],
        rightColumn: [MatchingRightColumnAnswer],
        type: QuestionTypeEnums
    )
    
    var questionText: String? {
           switch self {
           case .multipleChoiceQuestion(_, _, _, let questionText, _, _):
               return questionText
           case .trueFalseQuestion(_, let questionText, _, _, _, _):
               return questionText
           case .dragAndDropQuestion(_, _, _, let questionText, _, _):
               return questionText
           case .matchingQuestion:
               return nil // Matching questions don't have `questionText`
           case .dropdownQuestion:
               return nil // Dropdown questions don't have `questionText`
           }
       }

       var codeBlockText: String? {
           switch self {
           case .multipleChoiceQuestion(_, _, let codeBlockText, _, _, _):
               return codeBlockText
           case .trueFalseQuestion(_, _, let codeBlockText, _, _, _):
               return codeBlockText
           case .dragAndDropQuestion(_, _, let codeBlockText, _, _, _):
               return codeBlockText
           case .matchingQuestion:
               return nil // Matching questions don't have `codeBlockText`
           case .dropdownQuestion(_, _, let codeBlockText, _, _):
               return codeBlockText
           }
       }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(QuestionTypeEnums.self, forKey: .type)

        switch type {
        case .multipleChoice:
            let id = try container.decode(String.self, forKey: .id)
            let explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
            let codeBlockText = try container.decodeIfPresent(String.self, forKey: .codeBlockText)
            let questionText = try container.decode(String.self, forKey: .questionText)
            let answers = try container.decode([MCQAnswer].self, forKey: .answerOptions)
            self = .multipleChoiceQuestion(
                id: id,
                explanation: explanation,
                codeBlockText: codeBlockText,
                questionText: questionText,
                answers: answers,
                type: type
            )
        case .trueFalse:
            let id = try container.decode(String.self, forKey: .id)
            let questionText = try container.decodeIfPresent(String.self, forKey: .questionText)
            let codeBlockText = try container.decodeIfPresent(String.self, forKey: .codeBlockText)
            let explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
            let answers = try container.decode([MCQAnswer].self, forKey: .answerOptions)
            self = .trueFalseQuestion(
                id: id,
                questionText: questionText,
                codeBlockText: codeBlockText,
                explanation: explanation,
                answers: answers,
                type: type
            )
        case .dropdown:
            let id = try container.decode(String.self, forKey: .id)
            let explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
            let codeBlockText = try container.decode(String.self, forKey: .codeBlockText)
            let options = try container.decode([MCQAnswer].self, forKey: .answerOptions)
            self = .dropdownQuestion(
                id: id,
                explanation: explanation,
                codeBlockText: codeBlockText,
                options: options,
                type: type
            )
        case .dragAndDrop:
            let id = try container.decode(String.self, forKey: .id)
            let explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
            let codeBlockText = try container.decodeIfPresent(String.self, forKey: .codeBlockText)
            let questionText = try container.decode(String.self, forKey: .questionText)
            let answers = try container.decode([MCQAnswer].self, forKey: .answerOptions)
            self = .dragAndDropQuestion(
                id: id,
                explanation: explanation,
                codeBlockText: codeBlockText,
                questionText: questionText,
                answers: answers,
                type: type
            )
        case .matching:
            let id = try container.decode(String.self, forKey: .id)
            let explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
            let leftColumnTitle = try container.decode(String.self, forKey: .leftColumnTitle)
            let rightColumnTitle = try container.decode(String.self, forKey: .rightColumnTitle)
            let leftColumn = try container.decode([MatchingLeftColumnQuestion].self, forKey: .leftColumn)
            let rightColumn = try container.decode([MatchingRightColumnAnswer].self, forKey: .rightColumn)
            self = .matchingQuestion(
                id: id,
                explanation: explanation,
                leftColumnTitle: leftColumnTitle,
                rightColumnTitle: rightColumnTitle,
                leftColumn: leftColumn,
                rightColumn: rightColumn,
                type: type
            )
        }
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case explanation
        case codeBlockText
        case questionText
        case type = "questionType"
        case answerOptions
        case leftColumnTitle
        case rightColumnTitle
        case leftColumn
        case rightColumn
    }

}

struct MCQAnswer: Decodable, Identifiable {
    let id: String
    let text: String
    let isCorrect: Bool?
}

struct MatchingLeftColumnQuestion: Decodable, Identifiable {
    let id: String
    let text: String
}

struct MatchingRightColumnAnswer: Decodable, Identifiable {
    let id: String
    let text: String
    let matchId: String
}

struct DropdownApiResponse {
    let id: String
    let explanation: String
    let codeBlockText: String
    let options: [Option]
    let type: String
}

struct DragAndDropApiResponse{
    let id: String
    let explanation: String
    let codeBlockText: String
    let options: [Option]
    let type: String
    
}

struct Option: Decodable, Identifiable {
    let id: String
    let text: String
    let isCorrect: Bool
}
