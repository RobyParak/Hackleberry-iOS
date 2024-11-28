//
//  HackleberryTheme.swift
//  Hackleberry
//
import SwiftUI

struct HackleberryTheme: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.purpleGrey80) // Using purpleGrey80 as the background
            .foregroundColor(Color.purple40) // Using purple40 as the foreground text color
    }
}

// Extend the View to apply the theme easily
extension View {
    func applyHackleberryTheme() -> some View {
        self.modifier(HackleberryTheme())
    }
}


