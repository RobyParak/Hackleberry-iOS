//
//  DragAndDropQuestion.swift
//  Hackleberry
//
//  Created by user270901 on 12/4/24.
//
import SwiftUI

struct DragAndDropQuestion: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedOptionId: UUID? // Tracks the currently selected option's ID
    let isConfirmEnabled: Bool // Enable or disable confirm button
    
    var body: some View {
        VStack(spacing: 16) {
            if case .dragAndDropQuestion(_, _, let codeBlockText, _, let options, _) = question {
                
                // Code Block with Drag-and-Drop functionality
                DragAndDropCodeBlock(
                    content: codeBlockText ?? "",
                    options: options
                ) { selectedWord in
                    // Trigger selection closure with the selected option
                    if let selectedOption = options.first(where: { $0.text == selectedWord.text }) {
                        onAnswerSelected(selectedOption)
                    }
                }
                .frame(maxHeight: 300)
                
                
            } else {
                // Fallback for invalid question type
                Text("Invalid question type for Drag and Drop.")
                    .foregroundColor(.red)
                    .padding()
            }
        }
        .padding()
    }
}
//
//struct DragAndDropQuestion_Previews: PreviewProvider {
//    static var previews: some View {
//        let mockQuestion = Question.dragAndDropQuestion(
//            id: "123e4567-e89b-12d3-a456-426614174000",
//            explanation: "The correct answer is 'void' because it specifies no return type.",
//            codeBlockText: """
//            public static **DROPDOWN** main(String[] args) {
//                System.out.println("Hello, World!");
//            }
//            """,
//            questionText: "Fill in the blank to complete the code.",
//            answers: [
//                Option(id: "1", text: "void", isCorrect: true),
//                Option(id: "2", text: "int", isCorrect: false),
//                Option(id: "3", text: "String", isCorrect: false),
//                Option(id: "4", text: "decimal", isCorrect: false)
//            ],
//            type: .dragAndDrop
//        )
//
//        DragAndDropQuestion(question: mockQuestion)
//            .previewLayout(.sizeThatFits)
//    }
//}
