//
//  DropdownQuestion.swift
//  Hackleberry
//

import SwiftUI

struct DropdownQuestion: View {
    let apiResponse: DropdownApiResponse

    @State private var selectedOption: String? = nil
    @State private var isCorrect: Bool? = nil
    @State private var hasConfirmed = false

    var body: some View {
        VStack(spacing: 16) {
            DropdownCodeBlock(
                content: apiResponse.codeBlockText,
                language: "Java",
                apiResponse: apiResponse,
                onOptionSelected: { option in
                    selectedOption = option
                    hasConfirmed = false
                }
            )

            Button(action: {
                if let selected = selectedOption,
                   let selectedOption = apiResponse.options.first(where: { $0.text == selected }) {
                    isCorrect = selectedOption.isCorrect
                    hasConfirmed = true
                }
            }) {
                Text("Confirm")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(selectedOption != nil ? Color.blue : Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .disabled(selectedOption == nil)

            if hasConfirmed {
                Text(isCorrect == true ? "Correct!" : "Not Quite")
                    .font(.headline)
                    .foregroundColor(isCorrect == true ? .green : .red)
            }
        }
        .padding(16)
    }
}

struct DropdownQuestion_Previews: PreviewProvider {
    static var previews: some View {
        let mockApiResponse = DropdownApiResponse(
            id: "123e4567-e89b-12d3-a456-426614174000",
            explanation: "The correct answer is 'void' because it specifies no return type.",
            codeBlockText: "public static **DROPDOWN** main(String[] args) { System.out.println(\"Hello, World!\"); }",
            options: [
                DropdownOption(id: "1", text: "void", isCorrect: true),
                DropdownOption(id: "2", text: "int", isCorrect: false),
                DropdownOption(id: "3", text: "string", isCorrect: false),
                DropdownOption(id: "4", text: "decimal", isCorrect: false)
            ],
            type: "DROPDOWN"
        )
        DropdownQuestion(apiResponse: mockApiResponse)
            .previewLayout(.sizeThatFits)
    }
}
