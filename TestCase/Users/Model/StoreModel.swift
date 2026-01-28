//
//  StoreModel.swift
//  UnitTestApp
//
//  Created by Thirumalai Ganesh G on 14/11/25.
//

import Foundation

protocol Fetchable {
    func fetchUsers() async throws -> [User]
}

protocol Storable {
    func storeUsers(_ users: [User]) async throws
}

class UserRepository {
    private let service: DataService
    
    init(service: DataService) {
        self.service = service
    }
    
    func getUsers() async throws -> [User] {
        return try await service.fetchUsers()
    }
}
