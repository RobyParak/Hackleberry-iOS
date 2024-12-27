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

    var body: some View {
        GeometryReader { geometry in
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading Questions...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the loader
                } else if viewModel.quizCompleted {
                    Text("You've completed all the questions! \nCorrect answers: \(viewModel.correctAnswers) / \(viewModel.totalQuestions)")
                                          .font(.headline)
                                          .multilineTextAlignment(.center)
                                          .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the completion text
                } else if let question = viewModel.currentQuestion {
                    VStack {
                        VStack(spacing: 20) {
                            ProgressBar(
                                progress: Double(viewModel.currentQuestionIndex + 1) / Double(viewModel.totalQuestions),
                                currentValue: viewModel.currentQuestionIndex + 1,
                                maxValue: viewModel.totalQuestions,
                                backgroundColor: Theme.white,
                                progressColor: Theme.green,
                                textColor: Theme.white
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
                            HStack(spacing: 16) { // Added spacing between the buttons
                                // See Explanation Button
                                Button(action: {
                                    showingExplanation.toggle() // Show ExplanationView
                                }) {
                                    Text("See Explanation")
                                        .font(.title3)
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 30)
                                        .frame(minHeight: 80) // Same height for both buttons
                                        .background(Color.gray)
                                        .cornerRadius(8)
                                }
                                .disabled(viewModel.selectedAnswerId == nil) // Disable when no answer is selected
                                .disabled(viewModel.currentQuestion?.explanation == nil) //disabled if no explanation is provided, maybe in this case it needs a feedback to the user
                                .frame(maxWidth: .infinity) // Make the button take up equal width
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow

                                // Next Question Button
                                Button(action: {
                                    viewModel.nextQuestion()
                                }) {
                                    Text("Next Question")
                                        .font(.title3)
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 44)
                                        .frame(minHeight: 80) // Same height for both buttons
                                        .background(Theme.green)
                                        .cornerRadius(8)
                                }
                                .frame(maxWidth: .infinity) // Make the button take up equal width
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow

                            }
                            .padding(.bottom, 14)
                            .padding(.horizontal, 16) // Horizontal padding for both buttons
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
                                               .frame(maxWidth: .infinity, maxHeight: .infinity) // Center the "no questions" message
                                       }
                                   }
                                   .frame(width: geometry.size.width, height: geometry.size.height)
                                   .background(Theme.gradientBackground.edgesIgnoringSafeArea(.all))
                                   .foregroundStyle(Theme.white)
                                   .sheet(isPresented: $showingExplanation) {
                                       ExplanationView(question: viewModel.currentQuestion!,   viewModel: viewModel) // Pass the current question.explanation and the view model
                                   }
                               }
                               .onAppear {
                                   viewModel.fetchQuestions(for: exerciseId)
                               }
                               .navigationBarTitleDisplayMode(.inline)
                           }
                       }
