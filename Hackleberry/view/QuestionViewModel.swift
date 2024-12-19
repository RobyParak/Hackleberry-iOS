import Foundation
import Combine

class QuestionViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var questions: [Question] = []
    @Published var currentQuestion: Question?
    @Published var currentQuestionIndex = 0
    @Published var totalQuestions = 0
    @Published var selectedAnswerId: UUID?
    @Published var isAnswered = false
    @Published var isCorrect = false
    @Published var quizCompleted = false
    @Published var connections: [String: String] = [:]
    @Published var validationMessage: String?
    @Published var shuffledAnswers: [Option] = [] // Store shuffled answers here

    private var allQuestions: [Question] = []

    func fetchQuestions(for exerciseId: UUID) {
        isLoading = true
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.2) {
            if let mockData = MockDataLoader.loadMockQuestions() {
                DispatchQueue.main.async {
                    self.allQuestions = mockData
                    self.questions = mockData
                    self.totalQuestions = mockData.count
                    self.currentQuestionIndex = 0
                    self.loadCurrentQuestion()
                    self.isLoading = false
                }
            } else {
                DispatchQueue.main.async {
                    self.isLoading = false
                    print("Failed to load mock questions")
                }
            }
        }
    }
    
    func selectAnswer(_ option: Option) {
        selectedAnswerId = option.id
        isAnswered = false
        validationMessage = nil
        print("Selected answer text: \(option.text) + \(option.id)") // Debug print statement
    }

    func validateCurrentAnswer() {
        guard let currentQuestion = currentQuestion,
              let selectedId = selectedAnswerId else {
            validationMessage = "Please select an answer."
            return
        }

        // Match the selected answer ID with options in the current question
        if let selectedOption = currentQuestion.options?.first(where: { $0.id == selectedId }) {
            isCorrect = selectedOption.isCorrect
            validationMessage = isCorrect ? "Correct!" : "Not quite."
        } else {
            validationMessage = "Invalid selection."
        }
        isAnswered = true
    }

    func nextQuestion() {
        guard currentQuestionIndex + 1 < allQuestions.count else {
            quizCompleted = true
            return
        }
        currentQuestionIndex += 1
        resetState()
        loadCurrentQuestion()
    }

    private func loadCurrentQuestion() {
        guard currentQuestionIndex < allQuestions.count else {
            quizCompleted = true
            return
        }
        currentQuestion = allQuestions[currentQuestionIndex]
        resetState() // Reset state and shuffle if needed
    }

    private func resetState() {
        selectedAnswerId = nil
        isAnswered = false
        isCorrect = false
        validationMessage = nil
        connections.removeAll() // Clear any existing connections for matching questions

        // Shuffle answers only for multiple-choice questions
        if let currentQuestion = currentQuestion,
           case let .multipleChoiceQuestion(_, _, _, _, answers, _) = currentQuestion {
            shuffledAnswers = answers.shuffled() // Shuffle answers locally
        } else {
            shuffledAnswers = [] // Clear shuffled answers for other question types
        }
    }


    func attemptConnection(leftId: String, rightId: String) {
        connections[leftId] = rightId
        checkAnswers()
    }

    private func checkAnswers() {
        guard let currentQuestion = currentQuestion,
              case let .matchingQuestion(_, _, _, _, leftColumn, rightColumn, _) = currentQuestion else { return }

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
