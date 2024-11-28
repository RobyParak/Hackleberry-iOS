//
//  PlainCodeBlock.swift
//  Hackleberry
//
//
import SwiftUI

struct PlainCodeBlock: View {
    let codeText: String

    var body: some View {
        ScrollView(.horizontal) {
            Text(codeText)
                .font(.system(.body, design: .monospaced))
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
        }
        .padding()
    }
}

struct PlainCodeBlock_Previews: PreviewProvider {
    static var previews: some View {
        PlainCodeBlock(
            codeText: """
            public class Main {
                public static void main(String[] args) {
                    System.out.println("Hello, World!");
                }
            }
            """
        )
        .previewDisplayName("Java Code Preview")
    }
}
