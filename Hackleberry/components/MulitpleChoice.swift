//
//  MultipleChoiceCodeBlock.swift
//  Hackleberry
//

import SwiftUI

struct MultipleChoice: View {
    let question: Question
    @State private var selectedAnswer: MCQAnswer? = nil
    @State private var feedback: String? = nil
    @State private var shuffledAnswers: [MCQAnswer] = []
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Multiple Choice Question:")
                .font(.headline)
            if let questionText = extractQuestionText(from: question) {
                Text(questionText)
                    .font(.body)
                    .padding(.bottom, 8)
            }
            
            if let codeBlockText = extractCodeBlockText(from: question), !codeBlockText.isEmpty {
                PlainCodeBlock(codeText: codeBlockText)
            }
            
            Text("Answers:")
                .font(.headline)
            
            VStack(alignment: .leading, spacing: 8) {
                ForEach(shuffledAnswers) { answer in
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
        .onAppear {
            if case let .multipleChoiceQuestion(_, _, _, _, answers, _) = question {
                shuffledAnswers = answers.shuffled()
            }
        }
    }
}
    
struct MultipleChoiceCodeBlock_Previews: PreviewProvider {
    static var previews: some View {
        if let question = MultipleChoicePreview.previewQuestion() {
            MultipleChoice(question: question)
                .previewLayout(.sizeThatFits)
        } else {
            Text("Failed to load preview question")
        }
    }
}

struct MultipleChoicePreview {
    static let sampleJSON = """
    {
        "id": "3312be6b-b64a-4262-92e5-d97fac2f407d",
        "questionText": "Aut non minus earum libero id consequuntur necessitatibus quo consequatur.",
        "codeBlockText": "using System;\\n\\nclass Example\\n{\\n    static void Main()\\n    {\\n        Console.WriteLine(\\\"Hello, World!\\\");\\n    }\\n}",
        "explanation": null,
        "questionType": "MultipleChoice",
        "answerOptions": [
            {
                "isCorrect": true,
                "id": "0550e135-865c-403e-a059-2b6f30692208",
                "text": "Accusamus quia voluptatem."
            },
            {
                "isCorrect": false,
                "id": "738f265a-69c9-46d8-8df9-732aad4aa9c4",
                "text": "Possimus amet corporis."
            },
            {
                    "isCorrect": false,
                    "id": "738f265a-69c9-46d8-8df9-732aa5759c4",
                    "text": "Memento mori."
            },
            {               
                    "isCorrect": false,
                    "id": "738f265a-69c9-46d8-8df9-732aa5759c2",
                    "text": "Tudor"
    },
        ]
    }
    """

    static func previewQuestion() -> Question? {
        return try? JSONDecoder().decode(Question.self, from: sampleJSON.data(using: .utf8)!)
    }
}
