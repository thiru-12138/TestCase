//
//  UserViewModelTests.swift
//  UserViewModelTests
//
//  Created by Thirumalai Ganesh G on 28/01/26.
//

import XCTest
@testable import TestCase

@MainActor
final class UserViewModelTests: XCTestCase {
    var viewModel: UserViewModel!
    var mockService: MockDataService!
    var repository: UserRepository!

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        mockService = MockDataService()
        repository = UserRepository(service: mockService)
        viewModel = UserViewModel(repository: repository)
    }

    func testLoadUsers_Success() async {
        mockService.shouldThrowError = false
        
        await viewModel.loadUsers()
        
        XCTAssertEqual(viewModel.users.count, 2)
        XCTAssertNil(viewModel.errorMsg)
    }

    func testLoadUsers_Failure() async {
        mockService.shouldThrowError = true
        
        await viewModel.loadUsers()
        
        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertEqual(viewModel.errorMsg, "Failed to Load")
    }
}
