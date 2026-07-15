//
//  RegisterScreen.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import SwiftUI

struct RegisterScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPsswrd = ""
    @State private var errorMsg = ""
    @State private var showErr: Bool = false
    
    var body: some View {
        Form {
            Section("Account") {
                TextField("Username", text: $username)
                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                SecureField("Password", text: $password)
                SecureField("Confirm Password", text: $confirmPsswrd)
            }
            Section {
                Button("Create Account"){
                    register()
                }
            }
        }
        .navigationTitle("Register")
        .alert("Registration Error", isPresented: $showErr) {
            Button("OK") { }
        } message: {
            Text(errorMsg)
        }
    }
        
        //Register Func:
        private func register() {
            guard !username.isEmpty else {
                errorMsg = "Username is required"
                showErr = true
                return
            }
            guard !email.isEmpty else {
                errorMsg = "Email is required"
                showErr = true
                return
            }
            guard password.count >= 7 else {
                errorMsg = "Password Must Be Minimum 7 Characters"
                showErr = true
                return
            }
            guard password == confirmPsswrd else {
                errorMsg = "Passwords Do Not Match"
                showErr = true
                return
            }
            AuthService.shared.signUp(
                email: email,
                password: password) { result in
                    DispatchQueue.main.async {
                        switch result {
                        case .success:
                            dismiss()
                        case .failure(let error):
                            print(error)
                            errorMsg = error.localizedDescription
                            showErr = true
                        }
                    }
                }
        }
    }

#Preview {
    NavigationStack {
        RegisterScreen()
    }
}
