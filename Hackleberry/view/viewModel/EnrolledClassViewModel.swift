//
//  EnrolledClassViewModel.swift
//  Hackleberry
//
import SwiftUI
import Combine

class EnrolledClassViewModel: ObservableObject {
    @Published var courses: [Course] = []
    private var cancellables = Set<AnyCancellable>()
    
    func fetchCourses() {
        // Mock API fetching logic
        
    }
}
