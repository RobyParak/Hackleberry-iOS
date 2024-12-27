//
//  QuestionComponent.swift
//  Hackleberry
//
import SwiftUI

struct QuestionComponent: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedAnswerId: UUID?
    let connections: [String: String]?
    let onConnectionAttempted: ((String, String) -> Void)?
    let validationMessage: String?
    let isCorrect: Bool?

    var body: some View {
        VStack {
            switch question {
            case .multipleChoiceQuestion:
                MultipleChoice(
                    question: question,
                    onAnswerSelected: { option in
                        onAnswerSelected(option) // Callback to parent
                    },
                    selectedAnswerId: selectedAnswerId
                ).id(question.id)
            case .dropdownQuestion:
                DropdownQuestion(
                    question: question,
                    onAnswerSelected: { option in
                        onAnswerSelected(option) // Callback to parent
                    },
                    selectedOptionId: selectedAnswerId,
                    isCorrect: isCorrect
                )
            case .dragAndDropQuestion:
                DragAndDropQuestion(
                    question: question,
                    onAnswerSelected: { option in
                        onAnswerSelected(option) // Callback to parent
                    },
                    selectedOptionId: selectedAnswerId,
                    isCorrect: isCorrect,
                    isConfirmEnabled: selectedAnswerId != nil
           )
            case .matchingQuestion:
                MatchingQuestionComponent(
                    question: question,
                    connections: connections ?? [:],
                    validationMessage: validationMessage,
                    onLeftItemSelected: { leftId in
                        onConnectionAttempted?(leftId, "")
                    },
                    onRightItemSelected: { rightId in
                        onConnectionAttempted?("", rightId)
                    }
                )
            case .trueFalseQuestion:
                TrueFalse(
                    question: question,
                    onAnswerSelected: { option in
                        onAnswerSelected(option) // Callback to parent
                    },
                    selectedAnswerId: selectedAnswerId
                )
            }
        }
        .padding()
    }
}
