//
//  HackleberryApp.swift
//  Hackleberry
//

import SwiftUI

@main
struct HackleberryApp: App {
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                LandingPageView()
                    .environmentObject(SessionManager.shared)
                    .environmentObject(LandingPageViewModel(sessionManager: SessionManager.shared))
                    .applyHackleberryTheme()
            }
        }
    }
}
