//
//  CourseServiceApi.swift
//  Hackleberry
//

import Foundation

protocol CourseServiceApi {
    // Fetch courses for a specific student
    func getCourses(for studentId: String, completion: @escaping (Result<[CourseResponseDTO], Error>) -> Void)
}
