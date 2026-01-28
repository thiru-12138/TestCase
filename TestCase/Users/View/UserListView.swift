//
//  UserListView.swift
//  UnitTestApp
//
//  Created by Thirumalai Ganesh G on 14/11/25.
//

import SwiftUI

struct UserListView: View {
    @StateObject private var viewModel: UserViewModel
    
    init() {
        let apiservice = APIService()
        let repository = UserRepository(service: apiservice)
        _viewModel = StateObject(wrappedValue: UserViewModel(repository: repository))
    }
    
    var body: some View {
        NavigationView {
            List(viewModel.users) { user in
                VStack(alignment: .leading) {
                    Text(user.name).font(.headline)
                    Text(user.email).font(.subheadline)
                }
            }
            .navigationTitle("User List")
            .task {
                await viewModel.loadUsers()
            }
            .alert("Error", isPresented: $viewModel.isError, actions: {
                Button("Cancel", role: .cancel) { }
            }, message: {
                Text("\(viewModel.errorMsg ?? "")")
            })
        }
    }
}

#Preview {
    UserListView()
}
