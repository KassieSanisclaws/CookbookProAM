//
//  Authentication.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import Foundation
import FirebaseAuth
import Combine

class Authentication: ObservableObject {
    @Published var user: User?
    @Published var isLoggedIn: Bool = false
    
    init() {
        self.user = AuthService.shared.currentUser
        self.isLoggedIn = AuthService.shared.currentUser != nil
    }
    
//Si
}
