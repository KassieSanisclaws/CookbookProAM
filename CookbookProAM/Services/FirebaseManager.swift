//
//  FirebaseManager.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import FirebaseCore

class FirebaseManager {
    static let shared = FirebaseManager()
    private init() {
        FirebaseApp.configure()
    }
}
