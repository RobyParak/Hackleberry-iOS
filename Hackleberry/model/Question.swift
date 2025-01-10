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
        let rawType = try container.decode(String.self)

        switch rawType.lowercased() {
        case "draganddrop", "drag_and_drop":
            self = .dragAndDrop
        case "dropdown":
            self = .dropdown
        case "multiplechoice", "multiple_choice":
            self = .multipleChoice
        case "truefalse", "true_false":
            self = .trueFalse
        case "matching":
            self = .matching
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
        do {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let type = try container.decode(QuestionTypeEnums.self, forKey: .type)

            switch type {
            case .trueFalse:
                self = .trueFalseQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    questionText: try container.decodeIfPresent(String.self, forKey: .questionText),
                    codeBlockText: try container.decodeIfPresent(String.self, forKey: .codeBlockText),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    answers: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .multipleChoice:
                self = .multipleChoiceQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    codeBlockText: try container.decodeIfPresent(String.self, forKey: .codeBlockText),
                    questionText: try container.decode(String.self, forKey: .questionText),
                    answers: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .dragAndDrop:
                self = .dragAndDropQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    codeBlockText: try container.decodeIfPresent(String.self, forKey: .codeBlockText),
                    questionText: try container.decode(String.self, forKey: .questionText),
                    answers: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .dropdown:
                self = .dropdownQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    codeBlockText: try container.decode(String.self, forKey: .codeBlockText),
                    options: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .matching:
                self = .matchingQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    leftColumnTitle: try container.decode(String.self, forKey: .leftColumnTitle),
                    rightColumnTitle: try container.decode(String.self, forKey: .rightColumnTitle),
                    leftColumn: try container.decode([MatchingLeftColumnQuestion].self, forKey: .leftColumn),
                    rightColumn: try container.decode([MatchingRightColumnAnswer].self, forKey: .rightColumn),
                    type: type
                )
            }
        } catch {
            print("Decoding failed for Question: \(error.localizedDescription)")
            throw error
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
    let id: UUID
    let explanation: String
    let codeBlockText: String
    let options: [Option]
    let type: String
}

struct DragAndDropApiResponse: Decodable {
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
    let codeBlockFinder: String? // For drag-and-drop questions / optional
    let answerType: String?     // Handle optional field if it exists only CMS needs this. 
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
