//
//  StreakOverlay.swift
//  Hackleberry
//
import SwiftUI

struct StreakOverlay: View {
    @Binding var isVisible: Bool
    let onClose: () -> Void
    
    var body: some View {
        if isVisible {
            ZStack {
                // Background overlay to detect taps
                Theme.almostBlack.opacity(0.5)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            isVisible = false
                        }
                    }
                
                VStack(spacing: 0) {
                    HStack {
                        Button(action: {
                            withAnimation {
                                onClose()
                            }
                        }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Theme.white)
                                .padding(12)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    
                    VStack {
                        StreakComponent(
                            streakNumber: 5,
                            streakFreezeAvailable: true,
                            lastStreakDay: "2025-01-20"
                        )
                        .padding(24)
                    }
                    .contentShape(Rectangle())
                }
                .padding(.horizontal, 32)
            }
            .zIndex(1)
        }
    }
}
