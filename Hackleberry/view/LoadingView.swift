//
//  LoadingView.swift
//  Hackleberry
//

import SwiftUI

struct LoadingView: View {
    let message: String

    var body: some View {
        ZStack {
            Theme.gradientBackground
                          .edgesIgnoringSafeArea(.all)
            VStack(spacing: 20) {
                DynamicSpeechBubble {
                    Text(message)
                        .font(.headline)
                        .foregroundColor(Theme.darkGray)
                        .multilineTextAlignment(.center)
                        .padding(10)
                        .background(Theme.white)
                        .cornerRadius(8)
                }
                    Image("mascot")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .shadow(radius: 4)
                            
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle())
                    .scaleEffect(1.5)
            }
            .padding()
        }
        .applyHackleberryTheme()
    }
}
