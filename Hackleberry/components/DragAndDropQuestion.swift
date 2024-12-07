//
//  DragAndDropQuestion.swift
//  Hackleberry
//
//  Created by user270901 on 12/4/24.
//

import SwiftUI

struct DragAndDropQuestion: View {
    let response: DragAndDropApiResponse
    let onValidation: (Bool) -> Void
    
    @State private var isConfirmEnabled = false
    @State private var isValidOption = false

    var body: some View {
        VStack(spacing: 16) {
            DragAndDropCodeBlock(
                content: response.codeBlockText,
                options: response.options
            ) { selectedWord in
                isConfirmEnabled = true
                isValidOption = response.options.first { $0.text == selectedWord.text }?.isCorrect ?? false
            }
            .frame(maxHeight: 300)

            Button("Confirm") {
                onValidation(isValidOption)
            }
            .disabled(!isConfirmEnabled)
            .padding()
        }
        .padding()
    }
}

struct DragAndDropQuestion_Previews: PreviewProvider {
    static var previews: some View {
        let mockResponse = DragAndDropApiResponse(
            id: "123e4567-e89b-12d3-a456-426614174000",
            explanation: "The correct answer is 'void' because it specifies no return type.",
            codeBlockText: """
            public static **DROPDOWN** main(String[] args) {
                System.out.println("Hello, World!");
            }
            """,
            options: [
                Option(id: "1", text: "void", isCorrect: true),
                Option(id: "2", text: "int", isCorrect: false),
                Option(id: "3", text: "String", isCorrect: false),
                Option(id: "4", text: "decimal", isCorrect: false)
            ],
            type: "DragAndDrop"
        )

        DragAndDropQuestion(response: mockResponse) { isValid in
            print(isValid ? "Correct!" : "Try Again!")
        }
    }
}
