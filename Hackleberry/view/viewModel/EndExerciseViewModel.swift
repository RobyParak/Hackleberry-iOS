//
//  EndExerciseViewModel.swift
//  Hackleberry
//
import SwiftUI
import Combine

class EndExerciseViewModel: ObservableObject {
    @Published var xpGained: Int = 0
    @Published var streakBonus: Double = 1.0
    @Published var currentXP: Double = 0
    @Published var maxXP: Double = 0
    @Published var currentLevel: Int = 0

    // Mock data for now (replace with API fetching later)
    func fetchData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.xpGained = 10
            self.streakBonus = 1.5
            self.currentXP = 15
            self.maxXP = 40
            self.currentLevel = 4
        }
    }
}
