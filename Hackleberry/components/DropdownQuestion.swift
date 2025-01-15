//
//  DropdownQuestion.swift
//  Hackleberry
//
import SwiftUI

struct DropdownQuestion: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedOptionId: UUID?
    var body: some View {
        VStack(spacing: 16) {


            // DropdownCodeBlock
            if let options = extractOptions(from: question),
               let codeBlockText = question.codeBlockText {
                DropdownCodeBlock(
                    apiResponse: DropdownApiResponse(
                        id: UUID(uuidString: question.id) ?? UUID(),
                        explanation: question.explanation ?? "",
                        codeBlockText: codeBlockText,
                        options: options,
                        type: "dropdown"
                    ),
                    onOptionSelected: { selectedText in
                        if let selectedOption = options.first(where: { $0.text == selectedText }) {
                            onAnswerSelected(selectedOption)
                        }
                    }
                )
            }
        }
        .padding(16)
    }

    // Helper to extract explanation
    private func extractExplanation(from question: Question) -> String? {
        if case .dropdownQuestion(_, let explanation, _, _, _) = question {
            return explanation
        }
        return nil
    }

    // Helper to extract options
    private func extractOptions(from question: Question) -> [Option]? {
        if case .dropdownQuestion(_, _, _, let options, _) = question {
            return options
        }
        return nil
    }
}
