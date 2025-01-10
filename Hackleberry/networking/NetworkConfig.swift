//
//  NetworkConfig.swift
//  Hackleberry

// Singleton for managing network-related configurations
class NetworkConfig {
    static let shared = NetworkConfig()

    private init() {}

    // Base URL for the API - all services using this for now
    let baseUrl: String = "http://localhost:1032/"
    // actual URL for BE
    // http://api-delta.apps.inholland.hcs-lab.nl
}
