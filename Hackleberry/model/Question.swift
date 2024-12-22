//
//  Question.swift
//  Hackleberry
import Foundation

struct ExerciseQuestions: Decodable {
    let exerciseId: String
    let questions: [Question]
}

enum QuestionTypeEnums: Decodable {
    case multipleChoice
    case dropdown
    case dragAndDrop
    case matching
    case trueFalse

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawType = try container.decode(String.self).lowercased()
        switch rawType {
        case "multiple_choice": self = .multipleChoice
        case "true_false": self = .trueFalse
        case "dropdown": self = .dropdown
        case "drag_and_drop": self = .dragAndDrop
        case "matching": self = .matching
        default:
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unknown question type: \(rawType)")
        }
    }
}

enum Question: Decodable, Identifiable {
    var id: String {
        switch self {
        case .multipleChoiceQuestion(let id, _, _, _, _, _):
            return id
        case .trueFalseQuestion(let id, _, _, _, _, _):
            return id
        case .dropdownQuestion(let id, _, _, _, _):
            return id
        case .dragAndDropQuestion(let id, _, _, _, _, _):
            return id
        case .matchingQuestion(let id, _, _, _, _, _, _):
            return id
        }
    }
    
    case multipleChoiceQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String?,
        questionText: String,
        answers: [Option],
        type: QuestionTypeEnums
    )
    case trueFalseQuestion(
        id: String,
        questionText: String?,
        codeBlockText: String?,
        explanation: String?,
        answers: [Option],
        type: QuestionTypeEnums
    )
    case dropdownQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String,
        options: [Option],
        type: QuestionTypeEnums
    )
    case dragAndDropQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String?,
        questionText: String,
        answers: [Option],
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
    
    var type: QuestionTypeEnums {
            switch self {
            case .multipleChoiceQuestion(_, _, _, _, _, let type):
                return type
            case .trueFalseQuestion(_, _, _, _, _, let type):
                return type
            case .dropdownQuestion(_, _, _, _, let type):
                return type
            case .dragAndDropQuestion(_, _, _, _, _, let type):
                return type
            case .matchingQuestion(_, _, _, _, _, _, let type):
                return type
            }
        }
    
    var explanation : String? {
        switch self {
        case .multipleChoiceQuestion(id: _, explanation: let explanation, codeBlockText: _, questionText: _, answers: _, type: _):
            return explanation
        case .trueFalseQuestion(id: _, questionText: _, codeBlockText: _, explanation: let explanation, answers: _, type: _):
            return explanation
        case .dropdownQuestion(id: _, explanation: let explanation, codeBlockText: _, options: _, type: _):
            return explanation
        case .dragAndDropQuestion(id: _, explanation: let explanation, codeBlockText: _, questionText: _, answers: _, type: _):
            return explanation
        case .matchingQuestion(id: _, explanation: let explanation, leftColumnTitle: _, rightColumnTitle: _, leftColumn: _, rightColumn: _, type: _):
            return explanation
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
            let answers = try container.decode([Option].self, forKey: .answerOptions)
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
            let answers = try container.decode([Option].self, forKey: .answerOptions)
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
            let options = try container.decode([Option].self, forKey: .answerOptions)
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
            let answers = try container.decode([Option].self, forKey: .answerOptions)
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
    let id: UUID
    let text: String
    let isCorrect: Bool
}

extension Question {
    var options: [Option]? {
        switch self {
        case .multipleChoiceQuestion(_, _, _, _, let answers, _):
            return answers
        case .trueFalseQuestion(_, _, _, _, let answers, _):
            return answers
        case .dropdownQuestion(_, _, _, let options, _):
            return options
        case .dragAndDropQuestion(_, _, _, _, let answers, _):
            return answers
        default:
            return nil
        }
    }
}
