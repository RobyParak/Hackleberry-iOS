//
//  ModuleServiceApi.swift
//  Hackleberry
//
import Foundation

protocol ModuleServiceApi {
    func getModules(for courseId: String, completion: @escaping (Result<[ModuleResponseDTO], Error>) -> Void)
}
