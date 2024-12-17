//
//  ExerciseListView.swift
//  Hackleberry
//
import SwiftUI

struct ExerciseListView: View {
    let exercises: [Exercise]
    let topicName: String
    
    let buttonHeight: CGFloat = 65 // button height for consistency

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text(topicName)
                    .font(.title3)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top, 16)

                Text("Exercises")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 4)

                if exercises.isEmpty {
                    Text("No exercises available.")
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(exercises, id: \.id) { exercise in
                                let viewModel = QuestionViewModel()
                                NavigationLink(destination: QuestionView(
                                    exerciseId: exercise.id,
                                    viewModel: viewModel
                                )) {
                                    HStack {
                                        Text("Exercise \(exercise.order)")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                        Spacer()
                                        if exercise.isTopicExam {
                                            Text("Exam")
                                                .font(.caption)
                                                .foregroundColor(.red)
                                                .padding(4)
                                                .cornerRadius(4)
                                        }
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity, minHeight: buttonHeight)
                                    .background(Color.blue)
                                    .cornerRadius(8)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.blue, lineWidth: 1)
                                    )
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                Spacer()
            }
            .applyHackleberryTheme()
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
