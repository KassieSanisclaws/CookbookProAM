//
//  AuthService.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import FirebaseAuth

class AuthService {
    static let shared = AuthService()
    
    private init() { }
    
 //Sign-Up Func:
    func signUp (
        email: String,
        password: String,
        completion: @escaping (Result<User, Error>) -> Void
    ) {
        Auth.auth().createUser(
            withEmail: email,
            password: password
        ) { result, error in
         if let error = error {
              completion(.failure(error))
               return
           }
            guard let user = result?.user else { return }
            completion(.success(user))
        }
    }
    
//SignIn Func:
     func signIn (
        email: String,
        password: String,
        completion: @escaping (Result<User, Error>) -> Void
     ) {
         Auth.auth().signIn(
            withEmail: email,
            password: password
         ) { result, error in
             if let error = error {
                 completion(.failure(error))
                 return
             }
             guard let user = result?.user else { return }
             completion(.success(user))
         }
            
     }
    
//SignOut Func:
    func signOut() {
        try? Auth.auth().signOut()
    }
    var currentUser: User? {
        Auth.auth().currentUser
    }
    
}
