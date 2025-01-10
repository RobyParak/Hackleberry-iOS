////
////  QuestionMapper.swift
////  Hackleberry
////
//import Foundation
//
//struct QuestionMapper {
//    static func mapToQuestion(from json: String) -> Question? {
//        guard let jsonData = json.data(using: .utf8) else {
//            print("Failed to convert JSON string to Data.")
//            return nil
//        }
//
//        do {
//            let decoder = JSONDecoder()
//            let baseData = try decoder.decode(QuestionBaseDTO.self, from: jsonData)
//
//            // Map DTO to Question based on type
//            switch baseData.questionType {
//            case .trueFalse:
//                return .trueFalseQuestion(
//                    id: baseData.id,
//                    questionText: baseData.questionText,
//                    codeBlockText: baseData.codeBlockText,
//                    explanation: baseData.explanation,
//                    answers: baseData.answerOptions.map {
//                        Option(
//                            id: UUID(uuidString: $0.id) ?? UUID(), // convert to UUID
//                            text: $0.text,
//                            isCorrect: $0.isCorrect
//                        )
//                    },
//                    type: .trueFalse
//                )
//            case .multipleChoice:
//                return .multipleChoiceQuestion(
//                    id: baseData.id,
//                    explanation: baseData.explanation,
//                    codeBlockText: baseData.codeBlockText,
//                    questionText: baseData.questionText ?? "",
//                    answers: baseData.answerOptions.map {
//                        Option(
//                            id: UUID(uuidString: $0.id) ?? UUID(), // convert to UUID
//                            text: $0.text,
//                            isCorrect: $0.isCorrect
//                        )
//                    },
//                    type: .multipleChoice
//                )
//            default:
//                print("Unsupported question type: \(baseData.questionType)")
//                return nil
//            }
//        } catch {
//            print("Error mapping JSON to Question: \(error.localizedDescription)")
//            return nil
//        }
//    }
//}
//
//
