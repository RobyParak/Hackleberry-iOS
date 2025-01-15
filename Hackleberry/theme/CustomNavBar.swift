//
//  CustomNavBar.swift
//  Hackleberry
//
import SwiftUI

extension UINavigationBarAppearance {
    static func hackleberryAppearance() -> UINavigationBarAppearance {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground() // Ensure the background is not translucent
        appearance.backgroundColor = UIColor(Theme.almostBlack) // Match top color of the background
        appearance.titleTextAttributes = [.foregroundColor: UIColor(Theme.white)] // Title color
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor(Theme.white)] // Large title color
        return appearance
    }
}
