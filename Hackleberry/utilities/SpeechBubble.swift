//
//  SpeechBubble.swift
//  Hackleberry
//
import SwiftUI

// Dynamic speech bubble view
struct DynamicSpeechBubble<Content: View>: View {
    let content: Content
    var cornerRadius: CGFloat = 15
    var tailSize: CGSize = CGSize(width: 20, height: 10)

    init(cornerRadius: CGFloat = 15, tailSize: CGSize = CGSize(width: 20, height: 10), @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.tailSize = tailSize
        self.content = content()
    }

    var body: some View {
        VStack {
            content
                .padding(12) // Add padding around the content
                .background(
                    SpeechBubble(cornerRadius: cornerRadius, tailSize: tailSize)
                        .fill(Theme.white)
                )
                .fixedSize(horizontal: false, vertical: false) // Let the bubble size dynamically
        }
    }
}

// Speech bubble shape
struct SpeechBubble: Shape {
    var cornerRadius: CGFloat
    var tailSize: CGSize

    func path(in rect: CGRect) -> Path {
        var path = Path()

        // Draw the rounded rectangle part of the bubble
        let bubbleRect = CGRect(
            x: 0,
            y: 0,
            width: rect.width,
            height: rect.height - tailSize.height
        )
        path.addRoundedRect(in: bubbleRect, cornerSize: CGSize(width: cornerRadius, height: cornerRadius))

        // Draw the tail
        let tailStartX = rect.width / 2 - tailSize.width / 2
        let tailEndX = rect.width / 2 + tailSize.width / 2
        let tailY = rect.height

        path.move(to: CGPoint(x: tailStartX, y: rect.height - tailSize.height))
        path.addLine(to: CGPoint(x: rect.width / 2, y: tailY))
        path.addLine(to: CGPoint(x: tailEndX, y: rect.height - tailSize.height))
        path.closeSubpath()

        return path
    }
}
