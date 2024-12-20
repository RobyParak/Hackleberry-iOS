//
//  TrueFalse.swift
//  Hackleberry
//

import SwiftUI

struct TrueFalse: View {
    let question: Question
    let onAnswerSelected: (Option) -> Void
    let selectedAnswerId: UUID? // Tracks the currently selected answer's ID

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // Display question text
            if let questionText = question.questionText {
                Text("Question: \(questionText)")
                    .font(.title3)
                    .foregroundStyle(Theme.white)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.bottom, 4)
            }

            // Display Code Block if available
            if let codeBlockText = question.codeBlockText {
                PlainCodeBlock(codeText: codeBlockText)
            }

            // ForEach to Display Answers
            ForEach(question.options ?? []) { answer in
                Button(action: {
                    onAnswerSelected(answer)
                }) {
                    Text(answer.text)
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity, minHeight: 80) // Fixed height, dynamic width
                        .background(
                            selectedAnswerId == answer.id ? Color.gray : Theme.darkGray
                        )
                        .foregroundColor(Theme.white)
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Theme.almostBlack) // Add border
                        )
                   .cornerRadius(8)
                   .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow
                }
            }
        }
        .padding()
    }
}

//struct TrueFalseCodeBlock_Previews: PreviewProvider {
//    static var previews: some View {
//        if let question = QuestionPreview.previewQuestion() {
//            TrueFalse(question: question)
//                .previewLayout(.sizeThatFits)
//        } else {
//            Text("Failed to load preview question")
//        }
//    }
//}
//
//
//struct QuestionPreview {
//    static let sampleJSON = """
//    {
//        "id": "346a333a-2053-4489-aadf-d966d387b917",
//        "questionText": "Is this a java code snippet?",
//        "codeBlockText": "public class Main {\\n\\n    public static void main(String[] args) {\\n        System.out.println(\\\"Hello, World!\\\");\\n    }\\n}",
//        "explanation": "Eaque aut at.",
//        "questionType": "TrueFalse",
//        "answerOptions": [
//            {
//                "isCorrect": true,
//                "id": "18b41cce-2173-4a76-8a2f-d966d387b917",
//                "text": "True"
//            },
//            {
//                "isCorrect": false,
//                "id": "49849a36-6b1c-452f-ae9a-7b67a79a75ef",
//                "text": "False"
//            }
//        ]
//    }
//    """
//
//    static func previewQuestion() -> Question? {
//        return QuestionMapper.mapToQuestion(from: sampleJSON)
//    }
//}
