//
//  JoinClassViewModel.swift
//  Hackleberry
//
import Foundation
import Combine

class JoinClassViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var successMessage: String?

    private let studentService: StudentServiceApi

    init(studentService: StudentServiceApi = StudentService()) {
        self.studentService = studentService
    }

    func joinClass(withCode code: String) {
        isLoading = true
        errorMessage = nil
        successMessage = nil

        studentService.joinAGroup(joinCode: code) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success:
                    self?.successMessage = "Successfully joined the class!"
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

