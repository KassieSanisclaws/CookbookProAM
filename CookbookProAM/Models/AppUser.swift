//
//  AppUser.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import Foundation

struct AppUser: Codable, Identifiable {
    var id: String { uid }
    var uid: String
    var email: String
    var username: String
    var role: String
}
