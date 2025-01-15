//
//  PlainCodeBlock.swift
//  Hackleberry
//
import SwiftUI

struct PlainCodeBlock: View {
    let codeText: String
    
    var body: some View {
        ScrollView {
            ScrollView(.horizontal) {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(cleanCodeText(codeText).split(separator: "\n"), id: \.self) { line in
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
        .frame(maxWidth: .infinity) // Ensure the ScrollView stretches fully
    }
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
