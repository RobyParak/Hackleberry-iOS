//
//  CourseServiceApi.swift
//  Hackleberry
//
import Foundation

protocol CourseServiceApi {
    func getCourses(completion: @escaping (Result<[CourseResponseDTO], Error>) -> Void)
}
