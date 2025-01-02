//
//  JoinClassOverlay.swift
//  Hackleberry
//

import SwiftUI

struct JoinClassOverlay: View {
    @Binding var isPresented: Bool
    private let codeLength: Int
    @State private var codeBoxes: [String]
    @FocusState private var focusedField: Int?

    init(isPresented: Binding<Bool>, codeLength: Int = 4) {
        self._isPresented = isPresented
        self.codeLength = codeLength
        self._codeBoxes = State(initialValue: Array(repeating: "", count: codeLength))
    }

    var body: some View {
        if isPresented {
            ZStack (alignment: .top) {
                Color.clear
                                   .ignoresSafeArea()
                                   .contentShape(Rectangle())
                                   .onTapGesture {
                                       isPresented = false
                                   }
                VStack(spacing: 10) {
                    header
                    descriptionText
                    codeInputFields
                    confirmButton
                }
                .padding(14)
                .background(Theme.darkGray)
                .cornerRadius(20)
                .shadow(radius: 10)
                .padding(.horizontal, 10)
                .onAppear { resetFields() }
            }
        }
    }

    private var header: some View {
        Text("Join a class")
            .font(.title2)
            .fontWeight(.bold)
            .foregroundColor(Theme.white)
    }

    private var descriptionText: some View {
        Text("Enter the code shared by your teacher.\nThis lets you enroll to your class and see all available courses for you!")
            .font(.body)
            .foregroundColor(Theme.white)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 10)
            .padding(.vertical, 14)
    }

    private var codeInputFields: some View {
        HStack(spacing: 10) {
            ForEach(0..<codeLength, id: \.self) { index in
                codeTextField(for: index)
            }
        }
        .padding(.bottom, 20)
    }

    private func codeTextField(for index: Int) -> some View {
        TextField("", text: $codeBoxes[index])
            .keyboardType(.numberPad)
            .font(.headline)
            .focused($focusedField, equals: index)
            .multilineTextAlignment(.center)
            .frame(width: 40, height: 40)
            .foregroundColor(Theme.darkGray)
            .background(Color.white)
            .cornerRadius(8)
            .shadow(radius: 10) // Drop shadow 
            .onChange(of: codeBoxes[index]) { _, newValue in
                handleCodeBoxChange(newValue, at: index)
            }
    }

    private func handleCodeBoxChange(_ newValue: String, at index: Int) {
        if newValue.count > 1 {
            codeBoxes[index] = String(newValue.prefix(1))
        }
        if !newValue.isEmpty && index < codeLength - 1 {
            focusedField = index + 1
        }
    }

    private var confirmButton: some View {
        Button(action: confirmAction) {
            Text("Confirm")
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(buttonBackgroundColor)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
        .padding(.horizontal, 40)
        .disabled(!isButtonEnabled)
    }

    private var buttonBackgroundColor: Color {
        isButtonEnabled ? Theme.purple : Color.gray
    }

    private var isButtonEnabled: Bool {
        codeBoxes.allSatisfy { $0.count == 1 }
    }

    private func confirmAction() {
        let classCode = codeBoxes.joined()
        print("Class code entered: \(classCode)")
        isPresented = false
        // TODO: Handle API call and feedback
    }

    private func resetFields() {
        codeBoxes = Array(repeating: "", count: codeLength)
        focusedField = nil
    }
}
