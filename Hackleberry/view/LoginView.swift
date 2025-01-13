//
//  LoginView.swift
//  Hackleberry
//
import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    @State private var isPasswordVisible = false
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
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
                
                // Email Input
                VStack(alignment: .leading, spacing: 4) {
                    Text("Email Address")
                        .font(.footnote)
                        .padding(.top, 30)
                    TextField("Input email address", text: $viewModel.email)
                        .padding()
                        .frame(height: 50)
                        .background(Color.white)
                        .cornerRadius(10)
                        .foregroundColor(Theme.darkGray)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                
                // Password Input
                VStack(alignment: .leading, spacing: 4) {
                    Text("Password")
                        .font(.footnote)
                    
                    HStack {
                        if isPasswordVisible {
                            TextField("Input your password", text: $viewModel.password)
                                .padding()
                                .foregroundColor(.black)
                        } else {
                            SecureField("Input your password", text: $viewModel.password)
                                .padding()
                                .foregroundColor(.black)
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
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                    .padding(.bottom, 14)
                }
                
                if viewModel.showError {
                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, 4)
                }
                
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
                .onChange(of: viewModel.isLoggedIn) { isLoggedIn in
                    if isLoggedIn {
                        navigationPath.append("LandingPage")
                    }
                }
                
                // Forgot Password
                NavigationLink(destination: ForgotPasswordView()) {
                    Text("Forgot password?")
                        .font(.callout)
                        .fontWeight(.bold)
                        .foregroundColor(Color.blue)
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
                    }
                }
                Spacer()
            }
            .padding(30)
            .applyHackleberryTheme()
            .navigationBarBackButtonHidden(true) // Disable back navigation
            .navigationDestination(for: String.self) { value in
                if value == "LandingPage" {
                    LandingPageView()
                        .environmentObject(SessionManager.shared)
                        .environmentObject(LandingPageViewModel(sessionManager: SessionManager.shared))
                }
            }
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            LoginView()
        }
    }
}
