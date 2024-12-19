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

    var body: some View {
        GeometryReader { geometry in
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading Questions...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the loader
                } else if viewModel.quizCompleted {
                    Text("You've completed all the questions!")
                        .font(.headline)
                        .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the completion text
                } else if let question = viewModel.currentQuestion {
                    VStack {
                        VStack(spacing: 20) {
                            ProgressBar(
                                progress: Double(viewModel.currentQuestionIndex + 1) / Double(viewModel.totalQuestions),
                                currentQuestion: viewModel.currentQuestionIndex + 1,
                                totalQuestions: viewModel.totalQuestions
                            )
                           
                            QuestionComponent(
                                question: question,
                                onAnswerSelected: { option in
                                    viewModel.selectAnswer(option)
                                },
                                selectedAnswerId: viewModel.selectedAnswerId,
                                connections: viewModel.connections,
                                onConnectionAttempted: { leftId, rightId in
                                    viewModel.attemptConnection(leftId: leftId, rightId: rightId)
                                },
                                validationMessage: viewModel.validationMessage,
                                isCorrect: viewModel.isCorrect
                            )
                            
                            if viewModel.isAnswered {
                                Text(viewModel.validationMessage ?? "")
                                    .font(.body)
                                    .foregroundColor(viewModel.isCorrect == true ? .green : .red)
                                    .padding()
                            }
                        }
                        Spacer() // Pushes the button to the bottom
                        
                        if viewModel.isAnswered {
                            Button(action: {
                                viewModel.nextQuestion()
                            }){
                                Text("Next Question")
                                    .font(.title3)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 34)
                                    .frame(minHeight: 80)
                                    .background(viewModel.selectedAnswerId == nil ? Color.gray : Theme.green)
                                    .cornerRadius(8)
                            }
                        } else {
                            Button(action: {
                                viewModel.validateCurrentAnswer()
                            }) {
                                Text("Confirm")
                                    .font(.title2)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 34)
                                    .frame(minHeight: 80)
                                    .background(viewModel.selectedAnswerId == nil ? Color.gray : Theme.green)
                                    .cornerRadius(8)
                            }
                            .disabled(viewModel.selectedAnswerId == nil)
                            .padding()
                        }
                    }
                } else {
                    Text("No questions available.")
                        .foregroundColor(Theme.white)
                        .padding()
                        .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the "no questions" message
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .onAppear {
            viewModel.fetchQuestions(for: exerciseId)
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(Theme.gradientBackground.edgesIgnoringSafeArea(.all))
        .foregroundStyle(Theme.white)
    }
}
