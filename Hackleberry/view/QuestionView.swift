//
//  QuestionView.swift
//  Hackleberry
//
//
// if exam has timer
// viewModel to ansersCorrect++
//
//
import SwiftUI

struct QuestionView: View {
    let courseId: UUID
    let exerciseId: UUID
    @ObservedObject var viewModel: QuestionViewModel
    @State private var showingExplanation = false
    @State private var navigateToFailed = false
    @State private var navigateToPassed = false
    @State private var showingNoExplanationMessage = false
    
    init(courseId: UUID, exerciseId: UUID, viewModel: QuestionViewModel? = nil) {
        self.courseId = courseId
        self.exerciseId = exerciseId
        self.viewModel = viewModel ?? QuestionViewModel(exerciseId: exerciseId)
    }
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                VStack {
                    if viewModel.isLoading {
                        loadingView
                    } else if let question = viewModel.currentQuestion {
                        QuestionDisplayView(
                            viewModel: viewModel,
                            question: question,
                            isAnswered: viewModel.isAnswered,
                            validationMessage: viewModel.validationMessage,
                            isCorrect: viewModel.isCorrect,
                            onAnswerSelected: { option in
                                viewModel.selectAnswer(option)
                            },
                            onConnectionAttempted: { leftId, rightId in
                                viewModel.updateMatchingSelection(leftId: leftId, rightId: rightId)
                            },
                            onValidate: {
                                viewModel.validateAnswer()
                            },
                            onNextQuestion: {
                                viewModel.nextQuestion()
                            },
                            showingExplanation: $showingExplanation,
                            showingNoExplanationMessage: $showingNoExplanationMessage
                        )
                    } else {
                        noQuestionsView
                    }
                }
                .frame(width: geometry.size.width, height: geometry.size.height)
                .background(Theme.gradientBackground.edgesIgnoringSafeArea(.all))
                .foregroundStyle(Theme.white)
                .overlay(
                    ExplanationOverlayIfNeeded(
                        question: viewModel.currentQuestion,
                        showingExplanation: $showingExplanation
                    )
                )
                .overlay(navigationOverlays)
                .overlay(
                    navigationOverlays
                        .onChange(of: viewModel.shouldNavigateToFailed) { shouldNavigate in
                            if shouldNavigate {
                                navigateToFailed = true
                            }
                        }
                        .onChange(of: viewModel.shouldNavigateToPassed) { shouldNavigate in
                            if shouldNavigate {
                                navigateToPassed = true
                            }
                        }
                )
                .onAppear {
                    navigateToFailed = false
                    navigateToPassed = false
                    Task {
                        await viewModel.fetchQuestions()
                    }
                }
                .task {
                    if viewModel.quizCompleted {
                        if viewModel.totalQuestions - viewModel.correctAnswers > 3 {
                            navigateToFailed = true
                        } else {
                            navigateToPassed = true
                        }
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

extension QuestionView {
    private var loadingView: some View {
        ProgressView("Loading Questions...")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

extension QuestionView {
    private var noQuestionsView: some View {
        Text("No questions available.")
            .foregroundColor(Theme.white)
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

extension QuestionView {
    private var navigationOverlays: some View {
        Group {
            NavigationLink(
                destination: ExerciseViewFailed(),
                isActive: $navigateToFailed
            ) { EmptyView() }
            .hidden()

            NavigationLink(
                destination: EndExerciseViewPass(courseId: courseId),
                isActive: $navigateToPassed
            ) { EmptyView() }
            .hidden()
        }
    }
}

extension QuestionView {
    private func ExplanationOverlayIfNeeded(question: Question?, showingExplanation: Binding<Bool>) -> some View {
        Group {
            if let question = question, showingExplanation.wrappedValue {
                ExplanationOverlay(question: question)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.bottom, 120)
                    .background(
                        Color.black.opacity(0.5)
                            .edgesIgnoringSafeArea(.all)
                            .onTapGesture {
                                showingExplanation.wrappedValue = false
                            }
                    )
            }
        }
    }
}
struct QuestionDisplayView: View {
    @ObservedObject var viewModel: QuestionViewModel
    let question: Question
    let isAnswered: Bool
    let validationMessage: String?
    let isCorrect: Bool
    let onAnswerSelected: (Option) -> Void
    let onConnectionAttempted: (String, String) -> Void
    let onValidate: () -> Void
    let onNextQuestion: () -> Void
    @Binding var showingExplanation: Bool
    @Binding var showingNoExplanationMessage: Bool

    var body: some View {
        VStack {
            VStack(spacing: 20) {
                ProgressBar(
                    progress: Double(viewModel.currentQuestionIndex + 1) / Double(viewModel.totalQuestions),
                    currentValue: viewModel.currentQuestionIndex + 1,
                    maxValue: viewModel.totalQuestions,
                    backgroundColor: Theme.white,
                    progressColor: Theme.green,
                    textColor: Theme.white,
                    animated: false
                )
                QuestionComponent(
                    question: question,
                    onAnswerSelected: { option in
                        if !viewModel.isAnswered { // Prevent changing the answer after confirmation
                            viewModel.selectAnswer(option)
                        }
                    },
                    selectedAnswerId: viewModel.selectedAnswerId,
                    connections: viewModel.connections,
                    onConnectionAttempted: { leftId, rightId in
                        if !viewModel.isAnswered { // Prevent updates to connections after confirmation
                            viewModel.updateMatchingSelection(leftId: leftId, rightId: rightId)
                        }
                    },
                    validationMessage: viewModel.validationMessage,
                    isCorrect: viewModel.isCorrect
                )
                .frame(maxWidth: .infinity)
                
                if isAnswered {
                    Text(validationMessage ?? "")
                        .font(.title)
                        .foregroundColor(isCorrect ? Theme.green : .red)
                }
            }
            Spacer()
            
            if isAnswered {
                answeredButtons
            } else {
                validateButton
            }
        }
    }

    private var answeredButtons: some View {
        HStack(spacing: 16) {
            explanationButton
            nextQuestionButton
        }
        .padding(.bottom, 14)
        .padding(.horizontal, 16)
    }

    private var explanationButton: some View {
        Button(action: {
            if question.explanation == nil {
                showingNoExplanationMessage = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    showingNoExplanationMessage = false
                }
            } else {
                showingExplanation.toggle()
            }
        }) {
            Text(showingExplanation ? "Close Explanation" : "See Explanation")
                .font(.title3)
                .padding(.vertical, 10)
                .padding(.horizontal, 30)
                .frame(minHeight: 80)
                .background(question.explanation == nil ? Color.gray : Theme.green)
                .cornerRadius(8)
        }
        .frame(maxWidth: .infinity)
        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2)
    }

    private var nextQuestionButton: some View {
        Button(action: {
            onNextQuestion()
        }) {
            Text("Next Question")
                .font(.title3)
                .padding(.vertical, 12)
                .padding(.horizontal, 44)
                .frame(minHeight: 80)
                .background(Theme.green)
                .cornerRadius(8)
        }
        .frame(maxWidth: .infinity)
        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2)
    }

    private var validateButton: some View {
        Button(action: onValidate) {
            Text("Confirm")
                .font(.title2)
                .padding(.vertical, 8)
                .padding(.horizontal, 34)
                .frame(minHeight: 80)
                .background(viewModel.isAnswerReady ? Theme.green : Color.gray)
                .cornerRadius(8)
        }
        .disabled(!viewModel.isAnswerReady)
        .padding(.bottom)
        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2)
    }
    
}
