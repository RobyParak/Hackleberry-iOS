//
//  HackleberryTheme.swift
//  Hackleberry
//
import SwiftUI

struct HackleberryTheme: ViewModifier {
    let font: Font
    let textColor: Color
    let background: LinearGradient

    init(font: Font = .custom("Nunito-Regular", size: 14),
         textColor: Color = Theme.white,
         background: LinearGradient = Theme.gradientBackground) {
        self.font = font
        self.textColor = textColor
        self.background = background
    }

    func body(content: Content) -> some View {
        content
            .background(background)
            .foregroundColor(textColor)
            .font(font)
    }
}

extension View {
    func applyHackleberryTheme(font: Font = .custom("Nunito-Regular", size: 14),
                               textColor: Color = Theme.white,
                               background: LinearGradient = Theme.gradientBackground) -> some View {
        self.modifier(HackleberryTheme(font: font, textColor: textColor, background: background))
    }

    func applySpecialButtonStyle() -> some View {
        self.modifier(SpecialButtonStyle())
    }

}

struct SpecialButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Theme.purple)
            .foregroundColor(Theme.white)
            .cornerRadius(8)
            .shadow(color: Theme.purple.opacity(0.5), radius: 5, x: 0, y: 5)
    }
}
// I was using this but it made the whole thing very slow so I removed it
//struct AnswerButtonStyle: ViewModifier {
//    let isSelected: Bool
//
//    func body(content: Content) -> some View {
//        content
//            .font(.subheadline)
//            .padding()
//            .frame(maxWidth: .infinity, minHeight: 80)
//            .background(isSelected ? Color.gray : Theme.darkGray)
//            .foregroundColor(Theme.white)
//            .cornerRadius(8)
//            .overlay(
//                RoundedRectangle(cornerRadius: 8)
//                    .stroke(Theme.almostBlack)
//            )
//    }
//}

struct Theme {
    static let gradientBackground = LinearGradient(
        gradient: Gradient(colors: [Color(hex: "#434141"), Color(hex: "#444444").opacity(0.88)]),
        startPoint: .top,
        endPoint: .bottom
    )
    static let green = Color(hex: "#369E27")
    static let purple = Color(hex: "#A744CD")
    static let white = Color(hex: "#F7F7F7")
    static let darkerWhite = Color(hex: "EBEBEB")
    static let darkGray = Color(hex: "#505050")
    static let almostBlack = Color(hex: "#2C2B2B")
    static let orange = Color(hex: "#F7A933")
    
    // Java syntax colors
    static let javaKeyword = Color(hex: "#569CD6") // Blue
    static let javaAnnotation = Color(hex: "#E87545") // Orange
    static let javaBraces = Color(hex: "#6A8759") // Green
    static let javaSemicolon = Color(hex: "#D69D85") // Light Brown
}


extension Color {
    init(hex: String) {
        let hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        let scanner = Scanner(string: hexSanitized)

        if hexSanitized.hasPrefix("#") {
            scanner.currentIndex = hexSanitized.index(after: hexSanitized.startIndex)
        }

        var rgbValue: UInt64 = 0
        if scanner.scanHexInt64(&rgbValue) {
            let red = Double((rgbValue >> 16) & 0xFF) / 255.0
            let green = Double((rgbValue >> 8) & 0xFF) / 255.0
            let blue = Double(rgbValue & 0xFF) / 255.0
            self.init(red: red, green: green, blue: blue)
        } else {
            #if DEBUG
            assertionFailure("Failed to parse hex color: \(hex)")
            #endif
            self = .black
        }
    }
}
