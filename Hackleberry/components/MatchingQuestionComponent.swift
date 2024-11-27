//
//  MatchingQuestionComponent.swift
//  Hackleberry
//

import SwiftUI

struct MatchingQuestionComponent: View {
    let question: Question

    @State private var selectedLeftId: String? = nil
    @State private var selectedRightId: String? = nil
    @State private var connections: [String: String] = [:]
    @State private var validationMessage: String? = nil
    private let boxHeight: CGFloat = 50 // Define a fixed height for uniformity

    var body: some View {
        if case let .matchingQuestion(_, explanation, leftColumnTitle, rightColumnTitle, leftColumn, rightColumn, _) = question {
            VStack(alignment: .leading, spacing: 16) {
                
                // Explanation (Optional)
                if let explanation = explanation {
                    Text(explanation)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
               
                HStack(alignment: .top, spacing: 16) {
                    
                    // Left Column
                    VStack(spacing: 8) {
                        Text(leftColumnTitle)
                            .font(.headline)
                        ForEach(leftColumn) { leftItem in
                            Text(leftItem.text)
                                .frame(height: boxHeight) // Apply fixed height
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(selectedLeftId == leftItem.id ? Color.blue.opacity(0.3) : Color.gray.opacity(0.2))
                                .cornerRadius(8)
                                .onTapGesture {
                                    handleLeftItemClick(id: leftItem.id)
                                }
                        }
                    }
                    .frame(maxWidth: .infinity)

                    // Right Column
                    VStack(spacing: 8) {
                        Text(rightColumnTitle)
                            .font(.headline)
                        ForEach(rightColumn) { rightItem in
                            Text(rightItem.text)
                                .frame(height: boxHeight) // Apply fixed height
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(selectedRightId == rightItem.id ? Color.green.opacity(0.3) : Color.gray.opacity(0.1))
                                .cornerRadius(8)
                                .onTapGesture {
                                    handleRightItemClick(id: rightItem.id)
                                }
                        }
                    }
                    .frame(maxWidth: .infinity)
                }

                // Connections and Validation
                VStack(alignment: .leading, spacing: 8) {
                    Text("Connections:")
                        .font(.headline)
                    ForEach(connections.keys.sorted(), id: \.self) { leftId in
                        if let rightId = connections[leftId] {
                            Text("🔗 \(leftId) → \(rightId)")
                        }
                    }

                    // Validation Message
                    if let validationMessage = validationMessage {
                        Text(validationMessage)
                            .font(.subheadline)
                            .foregroundColor(validationMessage == "Correct!" ? .green : .red)
                            .padding(.top, 8)
                    }
                }
            }
            .padding(16)
            .onChange(of: connections) { _ in
                checkAnswersAutomatically(leftColumn: leftColumn, rightColumn: rightColumn)
            }
        } else {
            Text("Unsupported Question Type")
                .foregroundColor(.red)
        }
    }

    private func handleLeftItemClick(id: String) {
        if selectedLeftId == id {
            selectedLeftId = nil // Deselect if already selected
        } else {
            selectedLeftId = id // Select new item
            attemptConnection()
        }
    }

    private func handleRightItemClick(id: String) {
        if selectedRightId == id {
            selectedRightId = nil // Deselect if already selected
        } else {
            selectedRightId = id // Select new item
            attemptConnection()
        }
    }

    private func attemptConnection() {
        guard let leftId = selectedLeftId, let rightId = selectedRightId else { return }

        // Create a connection
        connections[leftId] = rightId

        // Clear selections
        selectedLeftId = nil
        selectedRightId = nil
    }

    private func checkAnswersAutomatically(leftColumn: [MatchingLeftColumnQuestion], rightColumn: [MatchingRightColumnAnswer]) {
        // Check if all left column items have a match
        if connections.count == leftColumn.count {
            let isCorrect = connections.allSatisfy { (leftId, rightId) in
                if let correctMatch = rightColumn.first(where: { $0.id == rightId }) {
                    return correctMatch.matchId == leftId
                }
                return false
            }
            validationMessage = isCorrect ? "Correct!" : "Not quite"
        } else {
            validationMessage = nil
        }
    }
}

struct MatchingQuestionComponent_Previews: PreviewProvider {
    static var previews: some View {
        let mockApiResponse = Question.matchingQuestion(
            id: "123e4567-e89b-12d3-a456-426614174000",
            explanation: "Match the correct programming output with the input.",
            leftColumnTitle: "Input",
            rightColumnTitle: "Output",
            leftColumn: [
                MatchingLeftColumnQuestion(
                    id: "1",
                    text: "System.out.println(\"Hello\" + \"World\");"
                ),
                MatchingLeftColumnQuestion(
                    id: "2",
                    text: "System.out.println(5 > 10);"
                ),
                MatchingLeftColumnQuestion(
                    id: "3",
                    text: "System.out.println(5 * 3);"
                )
            ],
            rightColumn: [
                MatchingRightColumnAnswer(
                    id: "4",
                    text: "HelloWorld",
                    matchId: "1"
                ),
                MatchingRightColumnAnswer(
                    id: "5",
                    text: "false",
                    matchId: "2"
                ),
                MatchingRightColumnAnswer(
                    id: "6",
                    text: "15",
                    matchId: "3"
                )
            ],
            type: .matching
        )

        MatchingQuestionComponent(question: mockApiResponse)
    }
}
