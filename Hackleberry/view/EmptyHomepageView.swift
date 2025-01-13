//
//  EmptyHomepageView.swift
//  Hackleberry
//
import SwiftUI

struct EmptyHomepageView: View {
    let student: Student
    @State private var isJoinClassOverlayPresented = false
    
    var body: some View {
        VStack {
            VStack {
                // Speech bubble
                DynamicSpeechBubble {
                    Text("Welcome,\n\(student.firstName)!")
                        .font(.headline)
                        .foregroundColor(Theme.darkGray)
                        .background(Theme.white)
                        .multilineTextAlignment(.center)
                        .padding(10)
                }
                // Mascot image
                Image("mascot")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }            
            VStack { // Group text and button for better positioning
                Text("Enter the code shared by your teacher.\nThis lets you enroll to your class and see all available courses for you")
                    .font(.body)
                    .foregroundColor(Theme.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.vertical, 24)
                
                Button(action: {
                    // Show the "Join a Class" overlay
                    isJoinClassOverlayPresented = true
                }) {
                    Text("Join a class")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Theme.purple)
                        .foregroundColor(Theme.white)
                        .cornerRadius(10)
                        .padding(.horizontal, 40)
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .navigationBarBackButtonHidden(true) // Disable back navigation
        .overlay(
            JoinClassOverlay(isPresented: $isJoinClassOverlayPresented)
        )
    }
}
