//
//  RegistrationView.swift
//  Hackleberry
//
import SwiftUI

struct RegistrationView: View {
    @StateObject private var viewModel = RegistrationViewModel()
    @State private var navigateToLogin = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    // Header
                    HStack(spacing: 10) {
                        VStack {
                            Text("Welcome to")
                                .font(.largeTitle)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                                .multilineTextAlignment(.center)
                            Text("Hackleberry")
                                .font(.largeTitle)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.horizontal, 10)
                        
                        Image("mascot")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                    }
                    .padding(.top, 30)
                    
                    // Input Fields
                    Group {
                        InputField(title: "First Name *", text: $viewModel.firstName, placeholder: "e.g: Snake")
                        InputField(title: "Last Name *", text: $viewModel.lastName, placeholder: "e.g: Solid")
                        InputField(title: "Leaderboard Nickname", text: $viewModel.nickName, placeholder: "Avoid profanities")
                        InputField(title: "Email Address *", text: $viewModel.email, placeholder: "e.g: solidsnake@gmail.com", keyboardType: .emailAddress)
                        InputField(title: "Student Number *", text: $viewModel.studentNumber, placeholder: "Input your student number", keyboardType: .numberPad)
                            .onChange(of: viewModel.studentNumber) { newValue in
                                let filtered = newValue.filter { $0.isNumber }
                                viewModel.studentNumber = String(filtered.prefix(6))
                            }
                        SecureInputField(title: "Password *", text: $viewModel.password, placeholder: "Input your password")
                        SecureInputField(title: "Confirm Password *", text: $viewModel.confirmPassword, placeholder: "Confirm your password")
                    }
                    .padding(.bottom, 12)
                    
                    HStack {
                        Text("*Mandatory Fields")
                            .font(.footnote)
                        Spacer()
                    }
                    
                    // Error Message
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                            .padding(.top, 8)
                    }
                    
                    // Success Message
                    if viewModel.registrationSuccess {
                        Text("Registration successful! Redirecting to login...")
                            .foregroundColor(.green)
                            .font(.caption)
                            .padding(.top, 8)
                            .onAppear {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) { // Redirect after 3 seconds
                                    navigateToLogin = true
                                }
                            }
                    }
                    
                    // Sign Up Button
                    Button(action: {
                        viewModel.register()
                    }) {
                        if viewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(Color.gray)
                                .cornerRadius(10)
                                .padding(.horizontal, 4)
                        } else {
                            Text("Sign up")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(viewModel.isFormValid ? Theme.purple : Color.gray)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                                .padding(.horizontal, 4)
                        }
                    }
                    .disabled(!viewModel.isFormValid || viewModel.isLoading || viewModel.registrationSuccess) // Disable button after success

                    Divider()
                        .frame(height: 1)
                        .background(Theme.white)
                        .padding()
                    
                    // Sign In Link
                    HStack {
                        Text("Already have an account?")
                            .font(.body)
                        NavigationLink(destination: LoginView(), isActive: $navigateToLogin) { // Use isActive for navigation
                            Text("Sign in")
                                .font(.body)
                                .underline()
                                .foregroundColor(Color.blue)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .applyHackleberryTheme()
            .navigationBarBackButtonHidden(true) // Disable back navigation
        }
    }
}


struct InputField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.footnote)
            TextField(placeholder, text: $text)
                .foregroundColor(.black)
                .padding()
                .frame(height: 50)
                .background(Color.white)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                .keyboardType(keyboardType)
        }
    }
}

struct SecureInputField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    @State private var isPasswordVisible = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.footnote)
            HStack {
                if isPasswordVisible {
                    TextField(placeholder, text: $text)
                        .foregroundColor(.black)
                        .padding()
                } else {
                    SecureField(placeholder, text: $text)
                        .foregroundColor(.black)
                        .padding()
                }
                Button(action: {
                    isPasswordVisible.toggle()
                }) {
                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
                .padding(.trailing, 8)
            }
            .frame(height: 50)
            .background(Color.white)
            .cornerRadius(10)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
        }
    }
}

struct RegistrationView_Previews: PreviewProvider {
    static var previews: some View {
        RegistrationView()
    }
}
