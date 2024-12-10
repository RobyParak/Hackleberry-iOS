//
//  HackleberryTheme.swift
//  Hackleberry
//
import SwiftUI

struct HackleberryTheme: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Theme.gradientBackground) // Use the gradient background
            .foregroundColor(Theme.white)         // Default text color
    }
}

// Extend the View to apply the theme easily
extension View {
    func applyHackleberryTheme() -> some View {
        self.modifier(HackleberryTheme())
    }
}

// A specialized modifier for buttons using the purple color
struct SpecialButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Theme.purple)              // Special purple background
            .foregroundColor(Theme.white)          // White text on purple buttons
            .cornerRadius(8)                      // Rounded corners for buttons
            .shadow(color: Theme.purple.opacity(0.5), radius: 5, x: 0, y: 5) // Shadow effect
    }
}

// Extend the View to apply the special button style easily
extension View {
    func applySpecialButtonStyle() -> some View {
        self.modifier(SpecialButtonStyle())
    }
}

// Define a Theme struct for centralized color and gradient management
struct Theme {
    static let gradientBackground = LinearGradient(
        gradient: Gradient(colors: [Color(hex: "#434141"), Color(hex: "#444444").opacity(0.64)]),
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let purple = Color(hex: "#A744CD")     // Purple color for special buttons
    static let white = Color(hex: "#EBEBEB")     // Default text color
}

// Extend Color to initialize with a HEX code
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        scanner.currentIndex = hex.startIndex
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        let red = Double((rgbValue >> 16) & 0xFF) / 255.0
        let green = Double((rgbValue >> 8) & 0xFF) / 255.0
        let blue = Double(rgbValue & 0xFF) / 255.0
        self.init(red: red, green: green, blue: blue)
    }
}
