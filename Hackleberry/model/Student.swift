//
//  Student.swift
//  Hackleberry
//
import Foundation

struct Student : Codable{
    let id: UUID
    let firstName: String
    let lastName: String
    let email: String
    let nickname: String
    let studentNumber: String?
    let groupIds: [UUID]?
    
    init(id: UUID, firstName: String, lastName: String, email: String, nickname: String? = nil, studentNumber: String? = nil, groupIds: [UUID] = []) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.nickname = nickname ?? firstName // Use firstName if nickname is not entered
        self.studentNumber = studentNumber
        self.groupIds = groupIds
    }
}
