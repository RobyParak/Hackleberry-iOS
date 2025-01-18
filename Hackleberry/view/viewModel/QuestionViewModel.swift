//
//  QuestionViewModel.swift
//  Hackleberry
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
    @Published var correctAnswers = 0
    @Published var selectedLeftId: String? = nil
    @Published var selectedRightId: String? = nil
    
    private var allQuestions: [Question] = []
    private let endExerciseService = EndExerciseService()
    private var endExerciseStat: EndExerciseStatDTO?
    private let exerciseId: UUID
    
    init(exerciseId: UUID) {
        self.exerciseId = exerciseId
    }
    
    var isAnswerReady: Bool {
        guard let currentQuestion = currentQuestion else { return false }
        switch currentQuestion {
        case .multipleChoiceQuestion, .trueFalseQuestion:
            return selectedAnswerId != nil
        case .matchingQuestion:
            return connections.count > 0 && validationMessage == nil
        default:
            return false
        }
    }
    
    func fetchQuestions() async {
        isLoading = true
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.2) {
            //use the exericise ID once connected to the API
            if let mockData = MockDataLoader.loadMockQuestions() {
                DispatchQueue.main.async {
                    self.allQuestions = mockData
                    self.questions = mockData
                    self.totalQuestions = mockData.count
                    self.currentQuestionIndex = 0
                    self.loadCurrentQuestion()
                    self.isLoading = false
                    self.correctAnswers = 0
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
    }
    
    func validateAnswer(isMatchingQuestion: Bool = false) {
            validationMessage = nil
            isAnswered = false

            guard let currentQuestion = currentQuestion else {
                validationMessage = "Please select an answer."
                return
            }

            let isCorrect: Bool = {
                if isMatchingQuestion {
                    guard case let .matchingQuestion(_, _, _, _, answerOptions, _) = currentQuestion else { return false }
                    let leftOptions = answerOptions.filter { $0.side == "LeftColumn" }
                    let rightOptions = answerOptions.filter { $0.side == "RightColumn" }

                    guard connections.count == leftOptions.count else { return false }

                    return connections.allSatisfy { (leftId, rightId) in
                        rightOptions.first(where: { $0.id == rightId })?.anotherSideMatchingAnswerId == leftId
                    }
                } else {
                    return currentQuestion.options?.first(where: { $0.id == selectedAnswerId })?.isCorrect ?? false
                }
            }()

            handleValidationResult(isCorrect: isCorrect)
        }

    
    func updateMatchingSelection(leftId: String, rightId: String) {
        if !leftId.isEmpty { selectedLeftId = leftId }
        if !rightId.isEmpty { selectedRightId = rightId }

        if let leftId = selectedLeftId, let rightId = selectedRightId {
            connections[leftId] = rightId
            selectedLeftId = nil
            selectedRightId = nil

            if let currentQuestion = currentQuestion,
               case let .matchingQuestion(_, _, _, _, answerOptions, _) = currentQuestion {
                let leftOptions = answerOptions.filter { $0.side == "LeftColumn" }

                if connections.count == leftOptions.count {
                    validateAnswer(isMatchingQuestion: true)
                }
            }
        }
    }
    
    private func handleValidationResult(isCorrect: Bool) {
        self.isAnswered = true
        self.isCorrect = isCorrect
        self.validationMessage = isCorrect ? "Correct!" : "Not quite"
        updateCorrectAnswerCount(isCorrect: isCorrect)
    }
    
    func nextQuestion() {
        guard !isLastQuestion else {
            completeQuiz()
            return
        }
        moveToNextQuestion()
    }
    
    private func moveToNextQuestion() {
        currentQuestionIndex += 1
        loadCurrentQuestion()
    }
    
    private func completeQuiz() {
        quizCompleted = true
        // commented out because BE is not deployed
        //   createEndExerciseStat()
        //   sendEndExerciseStat { _ in }
    }
    
    private func createEndExerciseStat() {
        let numberOfAnswersIncorrect = totalQuestions - correctAnswers
        let isExerciseCompleted = isLastQuestion // Completed if all questions are answered
        
        endExerciseStat = EndExerciseStatDTO(
            exerciseId: exerciseId,
            isExerciseCompleted: isExerciseCompleted,
            numberOfAnswersCorrect: correctAnswers,
            numberOfAnswersIncorrect: numberOfAnswersIncorrect
        )
    }
    
    private func loadCurrentQuestion() {
        guard currentQuestionIndex < allQuestions.count else { return }
        currentQuestion = allQuestions[currentQuestionIndex]
        resetState()
    }
    
    private func resetState() {
        selectedAnswerId = nil
        isAnswered = false
        isCorrect = false
        validationMessage = nil
        connections.removeAll()
        selectedLeftId = nil
        selectedRightId = nil
    }
    
    private func attemptConnection(leftId: String, rightId: String) {
        connections[leftId] = rightId
        selectedLeftId = nil
        selectedRightId = nil
        validateAnswer()
    }
    
    private func updateCorrectAnswerCount(isCorrect: Bool) {
        if isCorrect {
            correctAnswers += 1
        }
    }
    
    private var isLastQuestion: Bool {
        currentQuestionIndex + 1 >= allQuestions.count
    }
    
    private func sendEndExerciseStat(completion: @escaping (StudentStatResponseDTO?) -> Void) {
        guard let stat = endExerciseStat else { return }
        endExerciseService.submitEndExerciseStat(stat) { response in
            DispatchQueue.main.async {
                completion(response)
            }
        }
    }
    var shouldNavigateToFailed: Bool {
        quizCompleted && (totalQuestions - correctAnswers > 3)
    }

    var shouldNavigateToPassed: Bool {
        quizCompleted && (totalQuestions - correctAnswers <= 3)
    }
}
