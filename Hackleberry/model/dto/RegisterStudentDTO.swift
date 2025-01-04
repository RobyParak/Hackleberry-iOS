//
//  RegisterStudentDTO.swift
//  Hackleberry
//
struct RegisterStudentDTO: Codable {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
    let confirmPassword: String
    let nickName: String
    let studentNumber: String?
}
