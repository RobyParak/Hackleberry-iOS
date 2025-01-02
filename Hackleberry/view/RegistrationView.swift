//
//  RegistrationView.swift
//  Hackleberry
//
import SwiftUI

struct RegistrationView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var nickName = ""
    @State private var email = ""
    @State private var studentNumber = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var errorMessage: String?
    
    var isFormValid: Bool {
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        password == confirmPassword
    }
    
    var body: some View {
        VStack(spacing: 16) {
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
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("First Name *")
                    .font(.subheadline)
                TextField("e.g: Snake", text: $firstName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Last Name *")
                    .font(.subheadline)
                TextField("e.g: Solid", text: $lastName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Leaderboard Nickname (Optional)")
                    .font(.subheadline)
                TextField("avoid profanities", text: $nickName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Email Address *")
                    .font(.subheadline)
                TextField("e.g: solidsnake@gmail.com", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Student Number *")
                    .font(.subheadline)
                TextField("Input your student number", text: $studentNumber)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.numberPad)
                    .onChange(of: studentNumber) { newValue in
                        if newValue.count > 6 {
                            studentNumber = String(newValue.prefix(6))
                        }
                    }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Password *")
                    .font(.subheadline)
                SecureField("Input your password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Confirm Password *")
                    .font(.subheadline)
                SecureField("Confirm your password", text: $confirmPassword)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            
            HStack {
                Text("*Mandatory Fields")
                    .font(.footnote)
                Spacer()
            }
            
            Button(action: {
                // check passwords match then call viewModel method
            }) {
                Text("Sign up")
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .disabled(!isFormValid)
            
            HStack {
                Text("Already have an account?")
                Text("Sign in")
                    .underline()
                    .foregroundStyle(Theme.purple)
                    .onTapGesture {
                        // navigate to loginView
                    }
            }
        }
        .padding(.horizontal, 25)
        .applyHackleberryTheme()
    }
}

struct RegistrationView_Previews: PreviewProvider {
    static var previews: some View {
        RegistrationView()
    }
}
