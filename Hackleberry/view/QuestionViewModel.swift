import Foundation
import Combine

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
    @Published var shuffledAnswers: [Option] = []
    @Published var correctAnswers = 0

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
                    self.correctAnswers = 0 // Reset correct answers when fetching new questions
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

        // Validate if the selected answer is correct
        if let selectedOption = currentQuestion.options?.first(where: { $0.id == selectedId }) {
            isCorrect = selectedOption.isCorrect
            validationMessage = isCorrect ? "Correct!" : "Not quite"
            isAnswered = true
            
            // Now we delegate the responsibility of updating the correct answer count
            updateCorrectAnswerCount(isCorrect: isCorrect)
        } else {
            validationMessage = "Invalid selection."
        }
    }

    // A separate method to update the correct answer count
    private func updateCorrectAnswerCount(isCorrect: Bool) {
        if isCorrect {
            correctAnswers += 1
        }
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
            updateCorrectAnswerCount(isCorrect: isCorrect) // Update correct answers count
        } else {
            validationMessage = nil
        }
    }
}
