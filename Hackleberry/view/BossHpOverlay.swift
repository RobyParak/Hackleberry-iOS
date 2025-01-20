//
//  BossHpOverlay.swift
//  Hackleberry
//
import SwiftUI

struct BossHpOverlay: View {
    @Binding var isVisible: Bool
    let onClose: () -> Void
    
    var body: some View {
        if isVisible {
            ZStack {
                Theme.almostBlack.opacity(0.5)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image("virus_large")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                    
                    Text("Boss Battle")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("This feature will be implemented next year. Stay tuned!")
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 24)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Button(action: {
                        withAnimation {
                            onClose()
                        }
                    }) {
                        Text("Close")
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .padding(.horizontal, 32)
                    }
                }
                .padding(24)
                .transition(.scale)
            }
            .zIndex(1)
        }
    }
}
