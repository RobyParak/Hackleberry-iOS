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
        let keywords = ["abstract", "assert", "boolean", "break", "byte", "case", "catch", "char", "class", "continue", "default", "do", "double", "else", "enum", "extends", "final", "finally", "float", "for", "if", "implements", "import", "instanceof", "int", "interface", "long", "native", "new", "null", "package", "private", "protected", "public", "return", "short", "static", "strictfp", "super", "switch", "synchronized", "this", "throw", "throws", "transient", "try", "void", "volatile", "while"]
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
                        result.append(StyledText(text: currentToken, color: Theme.javaAnnotation, weight: .bold)) // Orange for annotations
                    } else if keywords.contains(currentToken) {
                        result.append(StyledText(text: currentToken, color: Theme.javaKeyword, weight: .bold)) // Blue for keywords
                    } else {
                        result.append(StyledText(text: currentToken, color: Theme.white, weight: .regular)) // White for normal text
                    }
                    currentToken = ""
                }

                // Handle the special character
                if char == "{" || char == "}" {
                    result.append(StyledText(text: String(char), color: Theme.javaBraces, weight: .bold)) // Green for braces
                } else if char == ";" {
                    result.append(StyledText(text: String(char), color: Theme.javaSemicolon, weight: .regular)) // Light brown for semicolons
                } else {
                    result.append(StyledText(text: String(char), color: Theme.white, weight: .regular)) // Default for others
                }
            }
        }

        // Add the last accumulated token
        if !currentToken.isEmpty {
            if annotations.contains(currentToken) {
                result.append(StyledText(text: currentToken, color: Theme.javaAnnotation, weight: .bold))
            } else if keywords.contains(currentToken) {
                result.append(StyledText(text: currentToken, color: Theme.javaKeyword, weight: .bold))
            } else {
                result.append(StyledText(text: currentToken, color: Theme.white, weight: .regular))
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
