//
//  ForgotPasswordView.swift
//  Hackleberry
//

import SwiftUI

struct ForgotPasswordView: View {
    @StateObject private var viewModel = ForgotPasswordViewModel()
    @State private var showOverlay = false // State for overlay display
    @State private var errorMessage: String? = nil
    
    var body: some View {
        ZStack{
            VStack {
                HStack {
                    VStack(spacing: 4) {
                        Text("Welcome to")
                            .font(.largeTitle)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .multilineTextAlignment(.center)
                        Text("Hackleberry")
                            .font(.largeTitle)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 10)
                    
                    Image("mascot")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                }
                
                VStack(alignment: .leading) {
                    Text("Enter your account’s email address")
                        .font(.footnote)
                        .padding(.top, 30)

                    TextField("Input email address", text: $viewModel.email)
                        .padding()
                        .frame(height: 50)
                        .background(Color.white)
                        .cornerRadius(10)
                        .foregroundColor(Theme.darkGray)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray, lineWidth: 1)
                        )
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)  // Disables automatic capitalization
                        .textContentType(.emailAddress) // Improves autofill suggestions
                        .disableAutocorrection(true) // Disables autocorrection for better email input
                }
                .padding(.horizontal)

                
                Button(action: {
                    viewModel.sendResetPasswordEmail { result in
                        switch result {
                        case .success:
                            showOverlay = true
                            errorMessage = nil
                        case .failure(let error):
                            errorMessage = "Failed to send email: \(error.localizedDescription)"
                        }
                    }
                }) {
                    Text("Send Forgot Password Email")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(!viewModel.isEmailValid ? Color.gray : Theme.purple)
                        .foregroundColor(Theme.white)
                        .cornerRadius(10)
                }
                .disabled(!viewModel.isEmailValid)
                .padding(.horizontal)
                .padding(.vertical, 20)
                
                HStack {
                    NavigationLink(destination: LoginView()) {
                        Text("Back to Log in screen")
                            .font(.body)
                            .foregroundColor(Color.blue)
                    }
                }
               
                Spacer()
                // Sign Up Section
                HStack {
                    Text("Don't have an account?")
                        .font(.body)
                    NavigationLink(destination: RegistrationView()) {
                        Text("Sign up")
                            .font(.body)
                            .fontWeight(.bold)
                            .underline()
                            .foregroundColor(Color.blue)
                    }
                }
                
                Spacer() // Push content to the top
            }
            .padding()
            .applyHackleberryTheme()
            .navigationBarBackButtonHidden(true) // Disable back navigation
            .overlay(
                showOverlay ? SendForgotPasswordConfirmationOverlay(email: viewModel.email, showOverlay: $showOverlay) : nil
            )
        }
    }
}

struct ForgotPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ForgotPasswordView()
    }
}
