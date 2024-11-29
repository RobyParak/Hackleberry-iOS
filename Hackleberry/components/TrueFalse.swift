//
//  TrueFalse.swift
//  Hackleberry

import SwiftUI

struct TrueFalse: View {
    let question: Question
    @State private var selectedAnswer: MCQAnswer? = nil
    @State private var feedback: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("True/False Question:")
                .font(.headline)
            if let questionText = extractQuestionText(from: question) {
                Text(questionText)
                    .font(.body)
                    .padding(.bottom, 8)
            }
            if let codeBlockText = extractCodeBlockText(from: question) {
                PlainCodeBlock(codeText: codeBlockText)
            } else {
                Text("No Code Block Available")
                    .foregroundColor(.red)
                    .font(.subheadline)
            }

            Text("Answers:")
                .font(.headline)

            VStack(alignment: .leading, spacing: 8) {
                ForEach(extractAnswers(from: question)) { answer in
                    Button(action: {
                        selectedAnswer = answer
                        feedback = (answer.isCorrect ?? false) ? "Correct" : "Not quite"
                    }) {
                        Text(answer.text)
                            .font(.body)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(selectedAnswer?.id == answer.id ? Color.blue.opacity(0.2) : Color.gray.opacity(0.2))
                            .foregroundColor(.black)
                            .cornerRadius(8)
                    }
                }
            }

            if let feedback = feedback {
                Text(feedback)
                    .font(.subheadline)
                    .foregroundColor(feedback == "Correct" ? .green : .red)
            }
        }
        .padding()
    }
}

struct TrueFalseCodeBlock_Previews: PreviewProvider {
    static var previews: some View {
        if let question = QuestionPreview.previewQuestion() {
            TrueFalse(question: question)
                .previewLayout(.sizeThatFits)
        } else {
            Text("Failed to load preview question")
        }
    }
}


struct QuestionPreview {
    static let sampleJSON = """
    {
        "id": "346a333a-2053-4489-aadf-d966d387b917",
        "questionText": "Is this a java code snippet?",
        "codeBlockText": "public class Main {\\n\\n    public static void main(String[] args) {\\n        System.out.println(\\\"Hello, World!\\\");\\n    }\\n}",
        "explanation": "Eaque aut at.",
        "questionType": "TrueFalse",
        "answerOptions": [
            {
                "isCorrect": true,
                "id": "18b41cce-2173-4a76-8a2f-d966d387b917",
                "text": "True"
            },
            {
                "isCorrect": false,
                "id": "49849a36-6b1c-452f-ae9a-7b67a79a75ef",
                "text": "False"
            }
        ]
    }
    """

    static func previewQuestion() -> Question? {
        return QuestionMapper.mapToQuestion(from: sampleJSON)
    }
}
