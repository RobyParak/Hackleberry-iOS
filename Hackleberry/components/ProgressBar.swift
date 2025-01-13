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
    let animated: Bool // Toggle animation on/off

    @State private var animatedProgress: CGFloat = 0 // Animation state

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .frame(height: 12)
                        .foregroundColor(backgroundColor)

                    RoundedRectangle(cornerRadius: 10)
                        .frame(width: animatedProgress * (UIScreen.main.bounds.width * 0.85), height: 12)
                        .foregroundColor(progressColor)
                        .animation(animated ? .easeOut(duration: 0.8) : .none, value: animatedProgress) // Conditional animation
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
            animatedProgress = CGFloat(progress)
        }
        .onChange(of: progress) { newValue in
            animatedProgress = CGFloat(newValue) 
        }
    }
}

extension View {
    func `if`<Content: View>(
        _ condition: Bool,
        transform: (Self) -> Content
    ) -> some View {
        condition ? AnyView(transform(self)) : AnyView(self)
    }
}
