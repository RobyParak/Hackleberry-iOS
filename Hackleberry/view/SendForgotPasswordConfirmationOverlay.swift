//
//  SendForgotPasswordConfirmationOverlay.swift
//  Hackleberry
//
import SwiftUI

struct SendForgotPasswordConfirmationOverlay: View {
    let email: String
    @Binding var showOverlay: Bool // Bind to the parent view's state
    
    var body: some View {
        ZStack {
            // Background overlay
            Color.black.opacity(0.5)
                .ignoresSafeArea()
                .onTapGesture {
                    showOverlay = false // this closes the overlay if outside of it is tapped
                }

            VStack(spacing: 16) {
                // close button x
                HStack {
                    Button(action: {
                        showOverlay = false
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(Theme.white)
                            .padding(.trailing, 8)
                    }
                    Spacer()

                    Text("You have entered the following:")
                        .font(.headline)
                        .foregroundColor(Theme.white)
                    
                    Spacer()
                }

                Text(email)
                    .font(.title3)
                    .foregroundColor(Theme.white)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)

                Text("If there is an account associated to this email address, you will receive a forgot password link.")
                    .font(.headline)
                    .foregroundColor(Theme.white)
                    .multilineTextAlignment(.center)

            }
            .padding(.horizontal)
            .padding(.vertical, 60)
            .applyHackleberryTheme()
        }
    }
}
