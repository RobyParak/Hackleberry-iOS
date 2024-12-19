//
//  MatchingQuestionComponent.swift
//  Hackleberry
//

import SwiftUI

import SwiftUI

struct MatchingQuestionComponent: View {
    let question: Question
    let connections: [String: String] // Existing connections managed externally
    let onConnectionAttempted: (String, String) -> Void // Closure to attempt a connection
    let validationMessage: String? // Message managed by the parent (ViewModel)
    
    private let boxHeight: CGFloat = 50
    @State private var selectedLeftId: String? = nil
    @State private var selectedRightId: String? = nil

    var body: some View {
        if case let .matchingQuestion(_, explanation, leftColumnTitle, rightColumnTitle, leftColumn, rightColumn, _) = question {
            VStack(alignment: .leading, spacing: 16) {
                
                // Explanation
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
                                .frame(height: boxHeight)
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
                                .frame(height: boxHeight)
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

                // Connections Display (Debugging)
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
        } else {
            Text("Unsupported Question Type")
                .foregroundColor(.red)
        }
    }

    // Handle left and right item selection
    private func handleLeftItemClick(id: String) {
        if selectedLeftId == id {
            selectedLeftId = nil
        } else {
            selectedLeftId = id
            attemptConnection()
        }
    }

    private func handleRightItemClick(id: String) {
        if selectedRightId == id {
            selectedRightId = nil
        } else {
            selectedRightId = id
            attemptConnection()
        }
    }

    private func attemptConnection() {
        guard let leftId = selectedLeftId, let rightId = selectedRightId else { return }
        onConnectionAttempted(leftId, rightId)
        selectedLeftId = nil
        selectedRightId = nil
    }
}

//
//struct MatchingQuestionComponent_Previews: PreviewProvider {
//    static var previews: some View {
//        let mockApiResponse = Question.matchingQuestion(
//            id: "123e4567-e89b-12d3-a456-426614174000",
//            explanation: "Match the correct programming output with the input.",
//            leftColumnTitle: "Input",
//            rightColumnTitle: "Output",
//            leftColumn: [
//                MatchingLeftColumnQuestion(
//                    id: "1",
//                    text: "System.out.println(\"Hello\" + \"World\");"
//                ),
//                MatchingLeftColumnQuestion(
//                    id: "2",
//                    text: "System.out.println(5 > 10);"
//                ),
//                MatchingLeftColumnQuestion(
//                    id: "3",
//                    text: "System.out.println(5 * 3);"
//                )
//            ],
//            rightColumn: [
//                MatchingRightColumnAnswer(
//                    id: "4",
//                    text: "HelloWorld",
//                    matchId: "1"
//                ),
//                MatchingRightColumnAnswer(
//                    id: "5",
//                    text: "false",
//                    matchId: "2"
//                ),
//                MatchingRightColumnAnswer(
//                    id: "6",
//                    text: "15",
//                    matchId: "3"
//                )
//            ],
//            type: .matching
//        )
//
//        MatchingQuestionComponent(question: mockApiResponse)
//    }
//}
