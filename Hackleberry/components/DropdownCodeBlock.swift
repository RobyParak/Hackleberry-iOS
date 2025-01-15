//
//  DropdownCodeBlock.swift
//  Hackleberry
//
import SwiftUI

struct DropdownCodeBlock: View {
    let apiResponse: DropdownApiResponse
    let onOptionSelected: (String) -> Void
    
    @State private var selectedOption: String = ""
    
    var body: some View {
        ScrollView {
            ScrollView(.horizontal) {
                VStack(alignment: .leading, spacing: 4) {
                    let content = apiResponse.codeBlockText
                    let placeholderPattern = "\\*\\*GAP.*?\\*\\*"
                    let placeholderRange = content.range(of: placeholderPattern, options: .regularExpression)
                    let beforePlaceholder = placeholderRange != nil ? String(content[..<placeholderRange!.lowerBound]) : content
                    let afterPlaceholder = placeholderRange != nil ? String(content[placeholderRange!.upperBound...]) : ""
                    
                    HStack(alignment: .top, spacing: 0) {
                        ForEach(parseJavaCode(cleanCodeText(beforePlaceholder)), id: \.self) { styledText in
                            HighlightedText(
                                text: styledText.text,
                                color: styledText.color,
                                weight: styledText.weight
                            )
                        }
                        
                        if placeholderRange != nil {
                            Menu {
                                ForEach(apiResponse.options, id: \.id) { option in
                                    Button(option.text) {
                                        selectedOption = option.text
                                        onOptionSelected(option.text)
                                    }
                                }
                            } label: {
                                Text(selectedOption.isEmpty ? "Select an option" : selectedOption)
                                    .font(.system(size: 15, weight: .bold, design: .monospaced))
                                    .padding(4)
                                    .background(Color.gray.opacity(0.3))
                                    .cornerRadius(4)
                            }
                        }
                        
                        ForEach(parseJavaCode(cleanCodeText(afterPlaceholder)), id: \.self) { styledText in
                            HighlightedText(
                                text: styledText.text,
                                color: styledText.color,
                                weight: styledText.weight
                            )
                        }
                    }
                }
                .padding()
                .background(Color.black.opacity(0.9))
                .cornerRadius(8)
            }
        }
        .frame(maxWidth: .infinity)
    }
}


struct DropdownCodeBlock_Previews: PreviewProvider {
    static var previews: some View {
        DropdownCodeBlock(
            apiResponse: DropdownApiResponse(
                id: UUID(),
                explanation: "Select the correct value for the variable.",
                codeBlockText: "let x = **GAP1**;\nconsole.log(x);",
                options: [
                    Option(id: UUID(), text: "42", isCorrect: true, codeBlockFinder: nil, answerType: nil),
                    Option(id: UUID(), text: "'Hello'", isCorrect: false, codeBlockFinder: nil, answerType: nil),
                    Option(id: UUID(), text: "true", isCorrect: false, codeBlockFinder: nil, answerType: nil)
                ],
                type: "dropdown"
            ),
            onOptionSelected: { option in
                print("Selected: \(option)")
            }
        )
        .previewDisplayName("Dropdown Code Block Preview")
    }
}
