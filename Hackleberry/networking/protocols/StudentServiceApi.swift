//
//  StudentServiceApi.swift
//  Hackleberry
//
import Foundation

protocol StudentServiceApi {
    func fetchStudentById(id: UUID, completion: @escaping (Result<Student, Error>) -> Void)
    func fetchStudentStats(id: UUID, completion: @escaping (Result<StudentStat, Error>) -> Void) 
    func fetchStudentCourses(id: UUID, completion: @escaping (Result<[Course], Error>) -> Void)
    func fetchStudentAchievements(id: UUID, completion: @escaping (Result<[AchievementDetails], Error>) -> Void)
    func updateStudent(id: UUID, student: PutStudentDTO, completion: @escaping (Result<Student, Error>) -> Void)
    func joinAGroup(joinCode: String, completion: @escaping (Result<Void, Error>) -> Void) // New function
}
