//
//  UserModel.swift
//  UnitTestApp
//
//  Created by Thirumalai Ganesh G on 14/11/25.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
}
