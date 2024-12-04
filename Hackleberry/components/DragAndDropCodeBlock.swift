//
//  DragAndDropCodeBlock.swift
//  Hackleberry
//
//  Created by user270901 on 12/4/24.
//

import SwiftUI

struct DragAndDropCodeBlock: View {
    let content: String
    let options: [Option]
    let onDropComplete: (String) -> Void

    @State private var placeholderText = "____"
    @State private var placeholderBounds = CGRect.zero
    @State private var wordPositions: [String: CGPoint] = [:]
    @State private var draggingWord: String?

    // Additional debug highlight margin
    private let looseMargin: CGFloat = 12

    var body: some View {
        VStack {
            // Code block with placeholder
            HStack {
                Text(content.components(separatedBy: "**DROPDOWN**").first ?? "")
                ZStack {
                    // Highlight snapping area
                    Rectangle()
                        .fill(Color.yellow.opacity(0.3))
                        .frame(
                            width: placeholderBounds.width + 2 * looseMargin,
                            height: placeholderBounds.height + 2 * looseMargin
                        )
                        .offset(
                            x: placeholderBounds.minX - looseMargin,
                            y: placeholderBounds.minY - looseMargin
                        )
                        .allowsHitTesting(false) // Ensure it doesn't interfere with gestures
                    
                    // Placeholder text
                    Text(placeholderText)
                        .padding(4)
                        .background(
                            GeometryReader { geometry in
                                Color.clear
                                    .onAppear {
                                        // Update the placeholder bounds dynamically
                                        placeholderBounds = geometry.frame(in: .global)
                                    }
                            }
                        )
                        .border(Color.gray)
                }
                Text(content.components(separatedBy: "**DROPDOWN**").last ?? "")
            }
            .padding()

            // Draggable options
            HStack(spacing: 8) {
                ForEach(options) { option in
                    DraggableWord(
                        word: option.text,
                        onDragStarted: { draggingWord = option.text },
                        onDrop: { location in
                            guard let word = draggingWord else { return }
                            let dropPoint = CGPoint(x: location.x, y: location.y)
                            
                            // Check if within snapping bounds (loosened)
                            let snappingBounds = placeholderBounds.insetBy(
                                dx: -looseMargin,
                                dy: -looseMargin
                            )
                            if snappingBounds.contains(dropPoint) {
                                placeholderText = word
                                onDropComplete(word)
                            } else {
                                // Reset position logic here if needed
                            }
                            draggingWord = nil
                        }
                    )
                }
            }
        }
    }
}

