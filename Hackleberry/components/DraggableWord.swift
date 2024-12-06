//
//  DraggableWord.swift
//  Hackleberry
//
//  Created by user270901 on 12/4/24.
//

import SwiftUI

struct DraggableWord: View {
    let option: Option
    let isDisabled: Bool
    let onDragStarted: () -> Void
    let onDrop: (CGPoint, Option) -> Void

    @State private var dragOffset: CGSize = .zero

    var body: some View {
        GeometryReader { geometry in
            Text(option.text)
                .font(.system(size: 14, weight: .regular, design: .monospaced))
                .frame(width: 80, height: 20)
                .background(isDisabled ? Color.gray.opacity(0.5) : Color.gray.opacity(0.3))
                .cornerRadius(3)
                .opacity(isDisabled ? 0 : 1.0)
                .offset(dragOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            if !isDisabled {
                                dragOffset = value.translation
                                onDragStarted()
                            }
                        }
                        .onEnded { value in
                            if !isDisabled {
                                let globalLocation = CGPoint(
                                    x: geometry.frame(in: .global).origin.x + value.location.x,
                                    y: geometry.frame(in: .global).origin.y + value.location.y
                                )
                                onDrop(globalLocation, option)
                                dragOffset = .zero
                            }
                        }
                )
        }
        .frame(width: 80, height: 20)
    }
}
