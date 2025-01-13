//
//  ProgressBar.swift
//  Hackleberry
//
// This component is designed to display progression on any page,
// allowing the colors to be customized based on the specific page
import SwiftUI

struct ProgressBar: View {
    let progress: Double
    let currentValue: Int
    let maxValue: Int
    let backgroundColor: Color
    let progressColor: Color
    let textColor: Color
    
    @State private var animatedProgress: CGFloat = 0 // animation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .frame(height: 12)
                        .foregroundColor(backgroundColor)
                    
                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: CGFloat(progress) * (UIScreen.main.bounds.width * 0.85), height: 12)
                        .foregroundColor(progressColor)
                }
                Spacer()
                Text("\(currentValue)/\(maxValue)")
                    .font(.subheadline)
                    .foregroundColor(textColor)
            }
            .padding(.horizontal, 40)
            .frame(maxWidth: .infinity)
        }
        .onAppear {
            // Animate progress on view appearance
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { // Small delay to trigger animation
                animatedProgress = CGFloat(progress)
            }
        }
    }
}
