//
//  DropdownCodeBlock.swift
//  Hackleberry
//

import SwiftUI

struct DropdownCodeBlock: View {
    let content: String
    let language: String
    let apiResponse: DropdownApiResponse
    let onOptionSelected: (String) -> Void

    @State private var selectedOption: String = "_____"

    var body: some View {
        let placeholder = "**DROPDOWN**"
        let placeholderIndex = content.range(of: placeholder)
        let beforePlaceholder = placeholderIndex != nil ? String(content[..<placeholderIndex!.lowerBound]) : content
        let afterPlaceholder = placeholderIndex != nil ? String(content[placeholderIndex!.upperBound...]) : ""

        VStack(alignment: .leading, spacing: 8) {
            // Text before the placeholder
            Text(beforePlaceholder)
                .font(.system(size: 15, weight: .regular, design: .monospaced))
                .foregroundColor(.primary)

            // Dropdown replacing the placeholder
            Menu {
                ForEach(apiResponse.options, id: \.id) { option in
                    Button(option.text) {
                        selectedOption = option.text
                        onOptionSelected(option.text) // Notify parent of selection
                    }
                }
            } label: {
                Text(selectedOption)
                    .font(.system(size: 15, weight: .bold, design: .monospaced))
                    .foregroundColor(.blue)
            }

            // Text after the placeholder
            Text(afterPlaceholder)
                .font(.system(size: 15, weight: .regular, design: .monospaced))
                .foregroundColor(.primary)
        }
        .padding(16)
        .background(Color(.systemGray6))
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray, lineWidth: 1)
        )
    }
}

//struct DropdownCodeBlock_Previews: PreviewProvider {
//    static var previews: some View {
//        let mockApiResponse = DropdownApiResponse(
//            id: "123e4567-e89b-12d3-a456-426614174000",
//            explanation: "The correct answer is 'void' because it specifies no return type.",
//            codeBlockText: "public static **DROPDOWN** main(String[] args) { System.out.println(\"Hello, World!\"); }",
//            options: [
//                Option(id: "1", text: "void", isCorrect: true),
//                Option(id: "2", text: "int", isCorrect: false),
//                Option(id: "3", text: "string", isCorrect: false),
//                Option(id: "4", text: "decimal", isCorrect: false)
//            ],
//            type: "DROPDOWN"
//        )
//
//        DropdownCodeBlock(
//            content: "public static **DROPDOWN** main(String[] args) { System.out.println(\"Hello, World!\"); }",
//            language: "Java",
//            apiResponse: mockApiResponse,
//            onOptionSelected: { option in
//                print("Selected option: \(option)")
//            }
//        )
//        .previewLayout(.sizeThatFits)
//        .padding()
//    }
//}
