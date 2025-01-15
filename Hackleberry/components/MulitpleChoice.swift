//
//  MultipleChoiceswift
//  Hackleberry
//
import SwiftUI

struct MultipleChoice: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedAnswerId: UUID? // Simple property
    @State private var shuffledAnswers: [Option]

    init(question: Question, onAnswerSelected: @escaping (Option) -> Void, selectedAnswerId: UUID?) {
        self.question = question
        self.onAnswerSelected = onAnswerSelected
        self.selectedAnswerId = selectedAnswerId
        _shuffledAnswers = State(initialValue: question.options?.shuffled() ?? [])
    }

    let gridLayout = [
        GridItem(.adaptive(minimum: UIScreen.main.bounds.width / 3), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Display question text
                if let questionText = question.questionText {
                    Text(questionText)
                        .font(.title3)
                        .foregroundStyle(Theme.white)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, 4)
                }
                
                // Display code block if available
                if let codeBlockText = question.codeBlockText, !codeBlockText.isEmpty {
                    PlainCodeBlock(codeText: codeBlockText)
                }
                
                LazyVGrid(columns: gridLayout, spacing: 16) {
                    ForEach(shuffledAnswers, id: \.id) { answer in
                        Button(action: {
                            onAnswerSelected(answer)
                        }) {
                            Text(answer.text)
                                .font(.subheadline)
                                .padding()
                                .frame(maxWidth: .infinity, minHeight: 80)
                                .background(
                                    selectedAnswerId == answer.id ? Color.gray : Theme.darkGray
                                )
                                .foregroundColor(Theme.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Theme.almostBlack)
                                )
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow
                        }
                    }
                }
                .padding()
            }
        }
    }
}
