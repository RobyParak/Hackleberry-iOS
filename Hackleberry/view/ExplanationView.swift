//
//  ExplanationView.swift
//  Hackleberry
//
import SwiftUI

public struct ExplanationView: View {
    let question: Question
    @ObservedObject var viewModel: QuestionViewModel

    public var body: some View {
        // show the explanation, this probably needs some formatting since it will be a long string
        Text(question.explanation!)
                .font(.subheadline)
                .foregroundColor(.gray)
        
        HStack(spacing: 16) { // Added spacing between the buttons
            // back button
            Button(action: {
                //go back to previous screen
                
            }) {
                Text("Go Back")
                    .font(.title3)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 30)
                    .frame(minHeight: 80) // Same height for both buttons
                    .background(Color.gray)
                    .cornerRadius(8)
            }
            .disabled(viewModel.selectedAnswerId == nil) // Disable when no answer is selected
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
                    .background(viewModel.selectedAnswerId == nil ? Color.gray : Theme.green)
                    .cornerRadius(8)
            }
            .frame(maxWidth: .infinity) // Make the button take up equal width
            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2) // Drop shadow

        }
        .padding(.bottom, 14)
        .padding(.horizontal, 16) // Horizontal padding for both buttons
    }
}

