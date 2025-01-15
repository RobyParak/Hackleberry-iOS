//
//  MatchingQuestionComponent.swift
//  Hackleberry
//
import SwiftUI

struct MatchingQuestionComponent: View {
    let question: Question
    @State var connections: [String: String] = [:]
    let validationMessage: String?
    let onLeftItemSelected: (String) -> Void
    let onRightItemSelected: (String) -> Void

    @State private var currentSelectedLeftId: String? // Track selected left item
    @State private var currentSelectedRightId: String? // Track selected right item

    private let boxHeight: CGFloat = 50
    private let connectedSpacing: CGFloat = 10

    private let connectionColors: [Color] = [
        Color.green.opacity(0.2),
        Color.blue.opacity(0.2),
        Color.yellow.opacity(0.2),
        Color.orange.opacity(0.2),
        Color.purple.opacity(0.2)
    ]

    var body: some View {
        if case let .matchingQuestion(_, _, leftColumnTitle, rightColumnTitle, answerOptions, _) = question {
            let leftOptions = answerOptions.filter { $0.side == "LeftColumn" }
            let rightOptions = answerOptions.filter { $0.side == "RightColumn" }
            
            VStack(alignment: .leading, spacing: 16) {
                // Column Headers
                HStack {
                    Text(leftColumnTitle)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(rightColumnTitle)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                ForEach(0..<max(leftOptions.count, rightOptions.count), id: \.self) { index in
                    let leftItem = leftOptions.indices.contains(index) ? leftOptions[index] : nil
                    let rightItem = rightOptions.indices.contains(index) ? rightOptions[index] : nil

                    HStack(spacing: connectedSpacing) {
                        if let leftItem = leftItem {
                            Text(leftItem.text)
                                .frame(height: boxHeight)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(backgroundColor(for: leftItem.id, isLeft: true))
                                .cornerRadius(8)
                                .onTapGesture {
                                    toggleLeftItemSelection(leftItem.id)
                                }
                        } else {
                            Spacer().frame(height: boxHeight)
                        }

                        if let rightItem = rightItem {
                            Text(rightItem.text)
                                .frame(height: boxHeight)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(backgroundColor(for: rightItem.id, isLeft: false))
                                .cornerRadius(8)
                                .onTapGesture {
                                    toggleRightItemSelection(rightItem.id)
                                }
                        } else {
                            Spacer().frame(height: boxHeight)
                        }
                    }
                }
            }
            .padding(16)
        } else {
            Text("Unsupported Question Type")
                .foregroundColor(.red)
        }
    }

    private func toggleLeftItemSelection(_ itemId: String) {
        if currentSelectedLeftId == itemId {
            // Deselect the left item
            currentSelectedLeftId = nil
        } else {
            // Select the left item
            currentSelectedLeftId = itemId
            if let rightId = currentSelectedRightId {
                toggleConnection(leftId: itemId, rightId: rightId)
            }
        }
        onLeftItemSelected(currentSelectedLeftId ?? "")
    }

    private func toggleRightItemSelection(_ itemId: String) {
        if currentSelectedRightId == itemId {
            // Deselect the right item
            currentSelectedRightId = nil
        } else {
            // Select the right item
            currentSelectedRightId = itemId
            if let leftId = currentSelectedLeftId {
                toggleConnection(leftId: leftId, rightId: itemId)
            }
        }
        onRightItemSelected(currentSelectedRightId ?? "")
    }

    private func toggleConnection(leftId: String, rightId: String) {
        if connections[leftId] == rightId {
            connections.removeValue(forKey: leftId)
        } else {
            connections[leftId] = rightId
        }
        // Delay the reset to ensure state updates are completed
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.001) {
            self.currentSelectedLeftId = nil
            self.currentSelectedRightId = nil
        }
    }

    private func backgroundColor(for itemId: String, isLeft: Bool) -> Color {
        // Connected state
        if let connection = connections.first(where: { $0.key == itemId || $0.value == itemId }) {
            let index = connections.keys.sorted().firstIndex(of: connection.key) ?? 0
            return connectionColors[index % connectionColors.count]
        }

        // Selected but not connected
        if (isLeft && itemId == currentSelectedLeftId) || (!isLeft && itemId == currentSelectedRightId) {
            return Color.gray.opacity(0.3)
        }

        // Default state
        return Color.gray.opacity(0.1)
    }
}
