//
//  Student.swift
//  Hackleberry
//

struct Student {
    let id: String
    let firstName: String
    let lastName: String
    let email: String
    let nickname: String?
    let group: Group?
    
    init(id: String, firstName: String, lastName: String, email: String, nickname: String? = nil, group: Group? = nil) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.nickname = nickname
        self.group = group
    }
}

