//
//  PlainCodeBlock.swift
//  Hackleberry
//

import SwiftUI

struct HighlightedText: View {
    let text: String
    let color: Color
    let weight: Font.Weight

    var body: some View {
        Text(text)
            .foregroundColor(color)
            .fontWeight(weight)
    }
}

struct PlainCodeBlock: View {
    let codeText: String

    var body: some View {
        ScrollView {
            ScrollView(.horizontal) {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(codeText.split(separator: "\n"), id: \.self) { line in
                        HStack(alignment: .top, spacing: 0) {
                            ForEach(parseJavaCode(String(line)), id: \.self) { styledText in
                                HighlightedText(
                                    text: styledText.text,
                                    color: styledText.color,
                                    weight: styledText.weight
                                )
                            }
                        }
                    }
                }
                .font(.system(.body, design: .monospaced))
                .padding()
                .background(Color.black.opacity(0.9)) // Dark background, like IDEs
                .cornerRadius(8)
            }
        }
        .padding()
    }

    func parseJavaCode(_ line: String) -> [StyledText] {
        let keywords = ["public", "class", "static", "void", "main", "String", "System", "out", "println"]
        let annotations = ["@Override"]
        var result: [StyledText] = []

        // Tokenize the line while keeping special characters like braces, parentheses, and semicolons
        var currentToken = ""
        for char in line {
            if char.isLetter || char.isNumber {
                currentToken.append(char)
            } else {
                // Add the accumulated token
                if !currentToken.isEmpty {
                    if annotations.contains(currentToken) {
                        result.append(StyledText(text: currentToken, color: .orange, weight: .bold))
                    } else if keywords.contains(currentToken) {
                        result.append(StyledText(text: currentToken, color: .blue, weight: .bold))
                    } else {
                        result.append(StyledText(text: currentToken, color: .white, weight: .regular))
                    }
                    currentToken = ""
                }

                // Handle the special character
                if char == "{" || char == "}" {
                    result.append(StyledText(text: String(char), color: .green, weight: .bold)) // Braces in green
                } else if char == ";" {
                    result.append(StyledText(text: String(char), color: .red, weight: .regular)) // Semicolons in red
                } else {
                    result.append(StyledText(text: String(char), color: .white, weight: .regular)) // Default for others
                }
            }
        }

        // Add the last accumulated token
        if !currentToken.isEmpty {
            if annotations.contains(currentToken) {
                result.append(StyledText(text: currentToken, color: .orange, weight: .bold))
            } else if keywords.contains(currentToken) {
                result.append(StyledText(text: currentToken, color: .blue, weight: .bold))
            } else {
                result.append(StyledText(text: currentToken, color: .white, weight: .regular))
            }
        }

        return result
    }
}

struct StyledText: Hashable {
    let text: String
    let color: Color
    let weight: Font.Weight
}

struct PlainCodeBlock_Previews: PreviewProvider {
    static var previews: some View {
        PlainCodeBlock(
            codeText: """
            @Override
            public class Main {
                public static void main(String[] args) {
                    System.out.println("Hello, World!");
                }
            }
            """
        )
        .previewDisplayName("Java 17 Code Preview")
    }
}
