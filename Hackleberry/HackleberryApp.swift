//
//  HackleberryApp.swift
//  Hackleberry
//

import SwiftUI

@main
struct HackleberryApp: App {
    var body: some Scene {
        WindowGroup {
            CourseView()
                .applyHackleberryTheme()
        }
    }
}
