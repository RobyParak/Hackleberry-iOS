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
    let onDropComplete: (Option) -> Void

    @State private var placeholderBounds: CGRect = .zero
    @State private var snappedOption: Option? = nil
    @State private var draggingWord: Option? = nil

    let looseMargin: CGFloat = 12.0

    var body: some View {
        let parts = parseContent(content)

        VStack(spacing: 20) {
            // Display the code with dynamic placeholder snapping box
            HStack(alignment: .center, spacing: 4) {
                // Text before **DROPDOWN**
                Text(parts.before)
                    .font(.system(size: 14, weight: .regular, design: .monospaced))

                // Snapping box for the word
                GeometryReader { geometry in
                    ZStack {
                        Text(snappedOption?.text ?? "____")
                            .font(.system(size: 14, weight: .regular, design: .monospaced))
                            .frame(width: 80, height: 20)
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(3)
                            .onAppear {
                                placeholderBounds = geometry.frame(in: .global)
                                print("Placeholder bounds: \(placeholderBounds)") // Debug
                            }
                    }
                }
                .frame(width: 80, height: 20)

                // Text after **DROPDOWN**
                Text(parts.after)
                    .font(.system(size: 14, weight: .regular, design: .monospaced))
            }

            // Draggable words row
            HStack(spacing: 12) {
                ForEach(options) { option in
                    DraggableWord(
                        option: option,
                        isDisabled: snappedOption?.id == option.id,
                        onDragStarted: { draggingWord = option },
                        onDrop: { globalLocation, droppedOption in
                            guard let draggingWord = draggingWord else { return }

                            print("Drop location for \(draggingWord.text): \(globalLocation)") // Debugging
                            let snappingBounds = placeholderBounds.insetBy(dx: -looseMargin, dy: -looseMargin)
                            print("Snapping bounds: \(snappingBounds)") // Debugging

                            if snappingBounds.contains(globalLocation) {
                                // Snap the word to the placeholder
                                snappedOption = droppedOption
                                onDropComplete(droppedOption)
                            } else {
                                // Optionally handle invalid drop
                                print("\(droppedOption.text) dropped outside bounds")
                            }
                        }
                    )
                }
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity) // Ensures words don't leave the screen
        }
        .padding()
    }

    private func parseContent(_ content: String) -> (before: String, after: String) {
        // Parse the content to split into parts before and after the **DROPDOWN**
        let components = content.components(separatedBy: "**DROPDOWN**")
        guard components.count == 2 else {
            return (before: content, after: "")
        }
        return (before: components[0], after: components[1])
    }
}
