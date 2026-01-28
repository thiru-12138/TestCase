//
//  UserViewModel.swift
//  UnitTestApp
//
//  Created by Thirumalai Ganesh G on 14/11/25.
//

import Foundation
import Combine

@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var errorMsg: String?
    @Published var isError: Bool = false
    
    private let repository: UserRepository
    
    init(repository: UserRepository) {
        self.repository = repository
    }
    
    func loadUsers() async {
        do {
            let users = try await repository.getUsers()
            await MainActor.run { [weak self] in
                self?.users = users
            }
        } catch {
            await MainActor.run { [weak self] in
                self?.isError = true
                self?.errorMsg = "Failed to Load"
            }
        }
    }
    
}
