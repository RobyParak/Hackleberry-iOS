//
//  MultipleChoiceswift
//  Hackleberry
//
import SwiftUI

struct MultipleChoice: View {
    let question: Question
    @State private var selectedAnswer: MCQAnswer? = nil
    @State private var feedback: String? = nil
    @State private var shuffledAnswers: [MCQAnswer] = []

    var body: some View {
        ScrollView {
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
                setupQuestion()
            }
        }
    }

    private func setupQuestion() {
        // Reset state and shuffle answers when a new question is loaded
        selectedAnswer = nil
        feedback = nil
        if case let .multipleChoiceQuestion(_, _, _, _, answers, _) = question {
            shuffledAnswers = answers.shuffled()
        }
    }
}


    
struct MultipleChoice_Previews: PreviewProvider {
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
        "codeBlockText": null,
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
    
    struct MultipleChoiceCodeBlock_Previews: PreviewProvider {
        static var previews: some View {
            if let question = MultipleChoicePreviewWithCodeBlock.previewQuestion() {
                MultipleChoice(question: question)
                    .previewLayout(.sizeThatFits)
            } else {
                Text("Failed to load preview question")
            }
        }
    }
    struct MultipleChoicePreviewWithCodeBlock {
        static let sampleJSON = """
        {
            "id": "346a333a-2053-4489-aadf-d966d387b917",
            "questionText": "What will be the output of the following Java code?",
            "codeBlockText": "public class Main {\\n\\n    public static void main(String[] args) {\\n        Animal animal = new Dog();\\n        animal.speak();\\n    }\\n}\\n\\nclass Animal {\\n    public void speak() {\\n        System.out.println(\\\\\\"This is a generic animal sound.\\\\\\");\\n    }\\n}\\n\\nclass Dog extends Animal {\\n    @Override\\n    public void speak() {\\n        System.out.println(\\\\\\"Woof! Woof!\\\\\\");\\n    }\\n}",
            "explanation": "The method speak() is overridden in the Dog class. Since the object is of type Dog, the overridden method in Dog is called, printing 'Woof! Woof!'.",
            "questionType": "MultipleChoice",
            "answerOptions": [
                {
                    "isCorrect": false,
                    "id": "18b41cce-2173-4a76-8a2f-d966d387b917",
                    "text": "This is a generic animal sound."
                },
                {
                    "isCorrect": true,
                    "id": "49849a36-6b1c-452f-ae9a-7b67a79a75ef",
                    "text": "Woof! Woof!"
                },
                {
                    "isCorrect": false,
                    "id": "98d74b33-8d3e-4a91-b34a-d435b7c217d1",
                    "text": "The code will not compile."
                },
                {
                    "isCorrect": false,
                    "id": "ae345f89-6c5b-4a83-bcef-92e34f43567d",
                    "text": "An exception will be thrown."
                }
            ]
        }
        """
        
        static func previewQuestion() -> Question? {
            return try? JSONDecoder().decode(Question.self, from: sampleJSON.data(using: .utf8)!)
        }
    }
}

