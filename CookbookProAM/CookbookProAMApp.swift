//
//  CookbookProAMApp.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import SwiftUI

@main
struct CookbookProAM: App {
    init() {
        FirebaseManager.shared
    }

  var body: some Scene {
    WindowGroup {
      NavigationView {
        SplashScreen()
      }
    }
  }
}
