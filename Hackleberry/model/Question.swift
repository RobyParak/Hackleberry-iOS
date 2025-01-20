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

enum Question: Decodable, Identifiable, Equatable {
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
        case .matchingQuestion(let id, _, _, _, _, _):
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
        answerOptions: [MatchingOption],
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
        case .matchingQuestion(_, _, _, _, _, let type):
            return type
        }
    }

    var explanation: String? {
        switch self {
        case .multipleChoiceQuestion(_, let explanation, _, _, _, _):
            return explanation
        case .trueFalseQuestion(_, _, _, let explanation, _, _):
            return explanation
        case .dropdownQuestion(_, let explanation, _, _, _):
            return explanation
        case .dragAndDropQuestion(_, let explanation, _, _, _, _):
            return explanation
        case .matchingQuestion(_, let explanation, _, _, _, _):
            return explanation
        }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(QuestionTypeEnums.self, forKey: .type)

        do {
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
                    questionText: try container.decodeIfPresent(String.self, forKey: .questionText) ?? "", // Fallback to empty string
                    answers: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .dragAndDrop:
                self = .dragAndDropQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    codeBlockText: try container.decodeIfPresent(String.self, forKey: .codeBlockText),
                    questionText: try container.decodeIfPresent(String.self, forKey: .questionText) ?? "",
                    answers: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .dropdown:
                self = .dropdownQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    codeBlockText: try container.decodeIfPresent(String.self, forKey: .codeBlockText) ?? "", // Fallback to empty string
                    options: try container.decode([Option].self, forKey: .answerOptions),
                    type: type
                )
            case .matching:
                self = .matchingQuestion(
                    id: try container.decode(String.self, forKey: .id),
                    explanation: try container.decodeIfPresent(String.self, forKey: .explanation),
                    leftColumnTitle: try container.decodeIfPresent(String.self, forKey: .leftColumnTitle) ?? "",
                    rightColumnTitle: try container.decodeIfPresent(String.self, forKey: .rightColumnTitle) ?? "",
                    answerOptions: try container.decode([MatchingOption].self, forKey: .answerOptions),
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

struct MatchingOption: Decodable, Identifiable {
    let id: String
    let text: String
    let side: String // "LeftColumn" or "RightColumn"
    let anotherSideMatchingAnswerId: String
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

    var leftColumn: [MatchingOption]? {
        switch self {
        case .matchingQuestion(_, _, _, _, let answerOptions, _):
            return answerOptions.filter { $0.side == "LeftColumn" }
        default:
            return nil
        }
    }

    var rightColumn: [MatchingOption]? {
        switch self {
        case .matchingQuestion(_, _, _, _, let answerOptions, _):
            return answerOptions.filter { $0.side == "RightColumn" }
        default:
            return nil
        }
    }
}
extension Option: Equatable {
    static func == (lhs: Option, rhs: Option) -> Bool {
        return lhs.id == rhs.id &&
               lhs.text == rhs.text &&
               lhs.isCorrect == rhs.isCorrect &&
               lhs.codeBlockFinder == rhs.codeBlockFinder &&
               lhs.answerType == rhs.answerType
    }
}
extension Question {
    static func == (lhs: Question, rhs: Question) -> Bool {
        switch (lhs, rhs) {
        case let (.multipleChoiceQuestion(id1, explanation1, codeBlockText1, questionText1, answers1, type1),
                  .multipleChoiceQuestion(id2, explanation2, codeBlockText2, questionText2, answers2, type2)):
            return id1 == id2 &&
                   explanation1 == explanation2 &&
                   codeBlockText1 == codeBlockText2 &&
                   questionText1 == questionText2 &&
                   answers1 == answers2 &&
                   type1 == type2

        case let (.trueFalseQuestion(id1, questionText1, codeBlockText1, explanation1, answers1, type1),
                  .trueFalseQuestion(id2, questionText2, codeBlockText2, explanation2, answers2, type2)):
            return id1 == id2 &&
                   questionText1 == questionText2 &&
                   codeBlockText1 == codeBlockText2 &&
                   explanation1 == explanation2 &&
                   answers1 == answers2 &&
                   type1 == type2

        case let (.dropdownQuestion(id1, explanation1, codeBlockText1, options1, type1),
                  .dropdownQuestion(id2, explanation2, codeBlockText2, options2, type2)):
            return id1 == id2 &&
                   explanation1 == explanation2 &&
                   codeBlockText1 == codeBlockText2 &&
                   options1 == options2 &&
                   type1 == type2

        case let (.dragAndDropQuestion(id1, explanation1, codeBlockText1, questionText1, answers1, type1),
                  .dragAndDropQuestion(id2, explanation2, codeBlockText2, questionText2, answers2, type2)):
            return id1 == id2 &&
                   explanation1 == explanation2 &&
                   codeBlockText1 == codeBlockText2 &&
                   questionText1 == questionText2 &&
                   answers1 == answers2 &&
                   type1 == type2

        case let (.matchingQuestion(id1, explanation1, leftColumnTitle1, rightColumnTitle1, answerOptions1, type1),
                  .matchingQuestion(id2, explanation2, leftColumnTitle2, rightColumnTitle2, answerOptions2, type2)):
            return id1 == id2 &&
                   explanation1 == explanation2 &&
                   leftColumnTitle1 == leftColumnTitle2 &&
                   rightColumnTitle1 == rightColumnTitle2 &&
                   answerOptions1 == answerOptions2 &&
                   type1 == type2

        default:
            return false
        }
    }
}
extension MatchingOption: Equatable {
    static func == (lhs: MatchingOption, rhs: MatchingOption) -> Bool {
        return lhs.id == rhs.id &&
               lhs.text == rhs.text &&
               lhs.side == rhs.side &&
               lhs.anotherSideMatchingAnswerId == rhs.anotherSideMatchingAnswerId
    }
}
