//
//  QuestionView.swift
//  Hackleberry
//
//  Get all question from exercise ID that was given. Mock API for now
// endpoint is:
// http://localhost:8080/exercises/{exerciseId}/questions
//
//Put logic in viewModel, only use this for seeing.
// 1. get questions
// 2 call a method that based on type returs the component?
// disply question and options
//
// if exam has timer
// if exam confirm is automatic
// else confirm button triggers the event to validate answer
// viewModel to ansersCorrect++
//
//
import SwiftUI

struct QuestionView: View {
    let exerciseId: UUID
    @ObservedObject var viewModel: QuestionViewModel
    @State private var showingExplanation = false
    @State private var backendResponse: StudentStatResponseDTO?
    
    init(exerciseId: UUID, viewModel: QuestionViewModel? = nil) {
          self.exerciseId = exerciseId
          self.viewModel = viewModel ?? QuestionViewModel(exerciseId: exerciseId)
      }
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading Questions...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.quizCompleted {
                    // In the pass/fail section:
                    if viewModel.totalQuestions - viewModel.correctAnswers > 3 {
                        // NavigationLink(destination: ExerciseViewFailed(backendResponse: response)) {
                        NavigationLink(destination: ExerciseViewFailed(), isActive: .constant(true)) {
                            EmptyView() // Trigger navigation automatically
                        }
                        .hidden() // Hide the invisible NavigationLink
                    } else {
                        // NavigationLink(destination: EndExerciseViewPass(backendResponse: response)) {
                        NavigationLink(destination: EndExerciseViewPass(), isActive: .constant(true)) {
                            EmptyView() // Trigger navigation automatically
                        }
                        .hidden() // Hide the invisible NavigationLink
                    }
                } else if let question = viewModel.currentQuestion {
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
                            
                            if viewModel.isAnswered {
                                Text(viewModel.validationMessage ?? "")
                                    .font(.title)
                                    .foregroundColor(viewModel.isCorrect ? Theme.green : .red)
                                    .padding()
                            }
                        }
                        Spacer() // Pushes the button to the bottom / what a tongue twister
                        
                        if viewModel.isAnswered {
                            HStack(spacing: 16) {
                                // See Explanation Button
                                Button(action: {
                                    showingExplanation.toggle() // Show ExplanationView
                                }) {
                                    Text("See Explanation")
                                        .font(.title3)
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 30)
                                        .frame(minHeight: 80)
                                        .background(Color.gray)
                                        .cornerRadius(8)
                                }
                                .disabled(viewModel.selectedAnswerId == nil)
                                .disabled(viewModel.currentQuestion?.explanation == nil) //disabled if no explanation is provided, maybe in this case it needs a feedback to the user
                                .frame(maxWidth: .infinity)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow
                                
                                // Next Question Button
                                Button(action: {
                                    viewModel.nextQuestion()
                                }) {
                                    Text("Next Question")
                                        .font(.title3)
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 44)
                                        .frame(minHeight: 80)
                                        .background(Theme.green)
                                        .cornerRadius(8)
                                }
                                .frame(maxWidth: .infinity) // Make the button take up equal width
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow
                                
                            }
                            .padding(.bottom, 14)
                            .padding(.horizontal, 16)
                        } else {
                            Button(action: {
                                viewModel.validateAnswer()
                            }) {
                                Text("Confirm")
                                    .font(.title2)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 34)
                                    .frame(minHeight: 80)
                                    .background(viewModel.isAnswerReady ? Theme.green : Color.gray)
                                    .cornerRadius(8)
                            }
                            .disabled(!viewModel.isAnswerReady)
                            .padding()
                            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow
                        }
                    }
                } else {
                    Text("No questions available.")
                        .foregroundColor(Theme.white)
                        .padding()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .background(Theme.gradientBackground.edgesIgnoringSafeArea(.all))
            .foregroundStyle(Theme.white)
            .sheet(isPresented: $showingExplanation) {
                ExplanationView(question: viewModel.currentQuestion!,   viewModel: viewModel)
            }
        }
        .onAppear {
            Task {
                await viewModel.fetchQuestions()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
