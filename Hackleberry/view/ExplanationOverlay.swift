//
//  ExplanationView.swift
//  Hackleberry
//
import SwiftUI

public struct ExplanationOverlay: View {
    let question: Question

    public var body: some View {
        VStack {
            Spacer() // Keeps the explanation at the bottom

            VStack {
                Text(question.explanation ?? "No explanation available.")
                    .font(.subheadline)
                    .foregroundColor(Theme.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Theme.almostBlack)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2)
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.5).edgesIgnoringSafeArea(.all))
    }
}
