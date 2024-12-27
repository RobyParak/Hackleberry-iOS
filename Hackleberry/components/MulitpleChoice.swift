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

//    
//struct MultipleChoice_Previews: PreviewProvider {
//    static var previews: some View {
//        if let question = MultipleChoicePreview.previewQuestion() {
//            MultipleChoice(question: question)
//                .previewLayout(.sizeThatFits)
//        } else {
//            Text("Failed to load preview question")
//        }
//    }
//}
//
//struct MultipleChoicePreview {
//    static let sampleJSON = """
//    {
//        "id": "3312be6b-b64a-4262-92e5-d97fac2f407d",
//        "questionText": "Aut non minus earum libero id consequuntur necessitatibus quo consequatur.",
//        "codeBlockText": null,
//        "explanation": null,
//        "questionType": "MultipleChoice",
//        "answerOptions": [
//            {
//                "isCorrect": true,
//                "id": "0550e135-865c-403e-a059-2b6f30692208",
//                "text": "Accusamus quia voluptatem."
//            },
//            {
//                "isCorrect": false,
//                "id": "738f265a-69c9-46d8-8df9-732aad4aa9c4",
//                "text": "Possimus amet corporis."
//            },
//            {
//                    "isCorrect": false,
//                    "id": "738f265a-69c9-46d8-8df9-732aa5759c4",
//                    "text": "Memento mori."
//            },
//            {               
//                    "isCorrect": false,
//                    "id": "738f265a-69c9-46d8-8df9-732aa5759c2",
//                    "text": "Tudor"
//    },
//        ]
//    }
//    """
//    
//    static func previewQuestion() -> Question? {
//        return try? JSONDecoder().decode(Question.self, from: sampleJSON.data(using: .utf8)!)
//    }
//    
//    struct MultipleChoiceCodeBlock_Previews: PreviewProvider {
//        static var previews: some View {
//            if let question = MultipleChoicePreviewWithCodeBlock.previewQuestion() {
//                MultipleChoice(question: question)
//                    .previewLayout(.sizeThatFits)
//            } else {
//                Text("Failed to load preview question")
//            }
//        }
//    }
//    struct MultipleChoicePreviewWithCodeBlock {
//        static let sampleJSON = """
//        {
//            "id": "346a333a-2053-4489-aadf-d966d387b917",
//            "questionText": "What will be the output of the following Java code?",
//            "codeBlockText": "public class Main {\\n\\n    public static void main(String[] args) {\\n        Animal animal = new Dog();\\n        animal.speak();\\n    }\\n}\\n\\nclass Animal {\\n    public void speak() {\\n        System.out.println(\\\\\\"This is a generic animal sound.\\\\\\");\\n    }\\n}\\n\\nclass Dog extends Animal {\\n    @Override\\n    public void speak() {\\n        System.out.println(\\\\\\"Woof! Woof!\\\\\\");\\n    }\\n}",
//            "explanation": "The method speak() is overridden in the Dog class. Since the object is of type Dog, the overridden method in Dog is called, printing 'Woof! Woof!'.",
//            "questionType": "MultipleChoice",
//            "answerOptions": [
//                {
//                    "isCorrect": false,
//                    "id": "18b41cce-2173-4a76-8a2f-d966d387b917",
//                    "text": "This is a generic animal sound."
//                },
//                {
//                    "isCorrect": true,
//                    "id": "49849a36-6b1c-452f-ae9a-7b67a79a75ef",
//                    "text": "Woof! Woof!"
//                },
//                {
//                    "isCorrect": false,
//                    "id": "98d74b33-8d3e-4a91-b34a-d435b7c217d1",
//                    "text": "The code will not compile."
//                },
//                {
//                    "isCorrect": false,
//                    "id": "ae345f89-6c5b-4a83-bcef-92e34f43567d",
//                    "text": "An exception will be thrown."
//                }
//            ]
//        }
//        """
//        
//        static func previewQuestion() -> Question? {
//            return try? JSONDecoder().decode(Question.self, from: sampleJSON.data(using: .utf8)!)
//        }
//    }
//}

