//
//  QuestionServiceApi.swift
//  Hackleberry
//

import Foundation

protocol QuestionServiceApi {
    // Fetch extra questions by exercise ID
    func getExtraQuestions(by exerciseId: String, completion: @escaping (Result<[QuestionBaseDTO], Error>) -> Void)
    
    // Fetch questions by exercise ID
    func getQuestions(by exerciseId: String, completion: @escaping (Result<[QuestionBaseDTO], Error>) -> Void)
}
