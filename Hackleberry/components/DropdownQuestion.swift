//
//  DropdownQuestion.swift
//  Hackleberry
//
import SwiftUI

struct DropdownQuestion: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedOptionId: UUID?
    let isCorrect: Bool?

    var body: some View {
        VStack(spacing: 16) {
            // Extract explanation
            if let explanation = extractExplanation(from: question) {
                Text(explanation)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            // Extract code block text
            if let codeBlockText = question.codeBlockText {
                Text(codeBlockText)
                    .font(.body)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)
            }

            // Dropdown Picker
            if let options = extractOptions(from: question) {
                Picker("Select an option", selection: Binding<UUID?>(
                    get: { selectedOptionId },
                    set: { newId in
                        if let selectedOption = options.first(where: { $0.id == newId }) {
                            onAnswerSelected(selectedOption)
                        }
                    }
                )) {
                    ForEach(options) { option in
                        Text(option.text).tag(option.id)
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }

            // Show Validation Result
            if let isCorrect = isCorrect {
                Text(isCorrect ? "Correct!" : "Not Quite")
                    .font(.headline)
                    .foregroundColor(isCorrect ? .green : .red)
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

//struct DropdownQuestion_Previews: PreviewProvider {
//    static var previews: some View {
//        let mockQuestion = Question.dropdownQuestion(
//            id: "123e4567-e89b-12d3-a456-426614174000",
//            explanation: "The correct answer is 'void' because it specifies no return type.",
//            codeBlockText: "public static **DROPDOWN** main(String[] args) { System.out.println(\"Hello, World!\"); }",
//            options: [
//                Option(id: "1", text: "void", isCorrect: true),
//                Option(id: "2", text: "int", isCorrect: false),
//                Option(id: "3", text: "string", isCorrect: false),
//                Option(id: "4", text: "decimal", isCorrect: false)
//            ],
//            type: .dropdown
//        )
//        DropdownQuestion(question: mockQuestion)
//            .previewLayout(.sizeThatFits)
//    }
//}
