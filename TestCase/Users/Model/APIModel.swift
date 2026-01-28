//
//  APIModel.swift
//  UnitTestApp
//
//  Created by Thirumalai Ganesh G on 14/11/25.
//

import Foundation

protocol DataService {
    func fetchUsers() async throws -> [User]
}

class APIService: DataService {
    func fetchUsers() async throws -> [User] {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { return [] }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([User].self, from: data)
    }
}

class MockDataService: DataService {
    var shouldThrowError = false
    
    func fetchUsers() async throws -> [User] {
        if shouldThrowError {
            throw URLError(.badServerResponse)
        }
        
        return [
            User(id: 1, name: "Ganesh", email: "Ganesh@mail.com"),
            User(id: 2, name: "Julie", email: "Julie@mail.com")
        ]
    }
}
