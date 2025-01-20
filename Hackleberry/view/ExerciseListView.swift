//
//  ExerciseListView.swift
//  Hackleberry
//
import SwiftUI

struct ExerciseListView: View {
    let courseId: UUID
    let exercises: [Exercise]
    let topicName: String
    
    let buttonHeight: CGFloat = 65 // button height for consistency

    var body: some View {
            VStack(alignment: .leading, spacing: 16) {
                Text(topicName)
                    .font(.title3)
                    .bold()
                    .padding(.horizontal)
                    .padding(.top, 16)

                if exercises.isEmpty {
                    Text("No exercises available.")
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(exercises, id: \.id) { exercise in
                                let viewModel = QuestionViewModel(exerciseId: exercise.id)
                                NavigationLink(destination: QuestionView(
                                    courseId: courseId,
                                    exerciseId: exercise.id,
                                    isTopicExam: exercise.isTopicExam,
                                    viewModel: viewModel
                                )) {
                                    HStack {
                                        Text("Exercise \(exercise.order)")
                                            .font(.headline)
                                            .foregroundColor(Theme.white)
                                        Spacer()
                                        if exercise.isTopicExam {
                                            Text("Exam")
                                                .font(.caption)
                                                .foregroundColor(.white)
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
}
