//
//  DraggableWord.swift
//  Hackleberry
//
//  Created by user270901 on 12/4/24.
//

import SwiftUI

struct DraggableWord: View {
    let word: String
    let onDragStarted: () -> Void
    let onDrop: (CGPoint) -> Void

    @State private var offset = CGSize.zero

    var body: some View {
        Text(word)
            .padding(8)
            .background(Color.gray)
            .cornerRadius(8)
            .offset(offset)
            .gesture(
                DragGesture()
                    .onChanged { gesture in
                        offset = gesture.translation
                        onDragStarted()
                    }
                    .onEnded { gesture in
                        onDrop(CGPoint(x: gesture.location.x + offset.width, y: gesture.location.y + offset.height))
                        offset = .zero
                    }
            )
    }
}
