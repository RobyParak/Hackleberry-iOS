//
//  AuthServiceApi.swift
//  Hackleberry
//
import Foundation

protocol AuthServiceAPI {
    func login(email: String, password: String, completion: @escaping (Result<LoginResponseDTO, Error>) -> Void)
    func register(dto: RegisterStudentDTO, completion: @escaping (Result<Void, Error>) -> Void)
    func logout(userId: String, completion: @escaping (Result<Void, Error>) -> Void)
  //  func refreshToken(dto: RefreshTokenDTO, completion: @escaping (Result<RefreshTokenResponseDTO, Error>) -> Void)
    func forgotPassword(email: String, completion: @escaping (Result<Void, Error>) -> Void)
}
