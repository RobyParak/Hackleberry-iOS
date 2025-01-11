//
//  RegisterStudentDTO.swift
//  Hackleberry
//
struct RegisterStudentDTO: Codable {
    let email: String
    let password: String
    let confirmPassword: String
    let firstName: String
    let lastName: String
    let studentNumber: String
    let nickName: String 
}
