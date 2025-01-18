//
//  HackleberryApp.swift
//  Hackleberry
//

import SwiftUI

@main
struct HackleberryApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(SessionManager.shared)
                .applyHackleberryTheme()
        }
    }
}

struct RootView: View {
    @EnvironmentObject var sessionManager: SessionManager

    var body: some View {
        NavigationStack {
            Group {
                if sessionManager.isLoggedIn {
                    LandingPageView()
                        .environmentObject(LandingPageViewModel(sessionManager: sessionManager))
                } else {
                    LoginView()
                }
            }
        }
    }
}

