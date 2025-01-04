//
//  LoginView.swift
//  Hackleberry
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    @State private var navigateToHome = false
    @State private var isPasswordVisible = false
    
    var body: some View {
        VStack(spacing: 16) {
            // Header
            HStack(spacing: 10) {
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

            VStack(alignment: .leading, spacing: 4) {
                Text("Email Address")
                    .font(.footnote)
                    .padding(.top, 30)
                TextField("Input email address", text: $viewModel.email)
                    .padding()
                    .frame(height: 50)
                    .background(Color.white)
                    .cornerRadius(10) // Rounded corners
                    .foregroundColor(Theme.darkGray)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Password")
                    .font(.footnote)

                HStack {
                    if isPasswordVisible {
                        TextField("Input your password", text: $viewModel.password)
                            .foregroundColor(Theme.darkGray)
                            .padding()
                    } else {
                        SecureField("input your password", text: $viewModel.password)
                            .padding()
                    }
                    Button(action: {
                        isPasswordVisible.toggle()
                    }) {
                        Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                            .foregroundColor(.gray)
                    }
                    .padding(.trailing, 14)
                }
                .frame(height: 50)
                .background(Color.white) // Explicit white background
                .cornerRadius(10) // Rounded corners
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                .padding(.bottom, 14)
            }

            
            // Error Message
            if viewModel.showError {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.horizontal)
            }
            
            // Login Button
            Button(action: {
                viewModel.login()
            }) {
                Text("Login")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(viewModel.isFormValid ? Theme.purple : Color.gray)
                    .foregroundColor(Theme.white)
                    .cornerRadius(10)
            }
            .disabled(!viewModel.isFormValid)
            
            // Forgot Password
            Button(action: {
                // Trigger forgotPasswordOverlay logic
            }) {
                Text("Forgot password?")
                    .font(.callout)
                    .foregroundColor(Color.white)
            }
            
            // Divider Line
            Divider()
                .background(Color.white)
                .padding(.horizontal)
            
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
                        //.shadow(color: Color.gray.opacity(0.6), radius: 0.3, x: 0, y: 0) // very subtle drop shadow
                }
            }
            Spacer()
        }
        .padding(30)
        .applyHackleberryTheme()
    }
}

extension LoginViewModel {
    var isFormValid: Bool {
        return !email.isEmpty && !password.isEmpty
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            LoginView()
        }
    }
}
