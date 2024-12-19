//
//  ProgressBar.swift
//  Hackleberry
//
import SwiftUI

struct ProgressBar: View {
    let progress: Double
    let currentQuestion: Int
    let totalQuestions: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .frame(height: 12)
                        .foregroundColor(Theme.white)
                    
                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: CGFloat(progress) * (UIScreen.main.bounds.width * 0.85), height: 12)
                        .foregroundColor(Theme.green)
                }
                Spacer()
                Text("\(currentQuestion)/\(totalQuestions)")
                    .font(.subheadline)
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 40)
        }
    }
}
