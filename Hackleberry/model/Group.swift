//
//  Group.swift
//  Hackleberry
//
import Foundation

struct StudentGroup {
    let id: UUID
    let name: String
    let teacherId: UUID
    
    init(id: UUID, name: String, teacherId: UUID) {
        self.id = id
        self.name = name
        self.teacherId = teacherId
    }
}
