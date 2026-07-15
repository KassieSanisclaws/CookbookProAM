//
//  SplashScreen.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import SwiftUI

struct SplashScreen: View {
  @State private var isActive: Bool = false
    
    var body: some View {
        if isActive {
            MainTabView()
        } else {
            VStack {
                Image(systemName: "fork.knife")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                
                Text("CookBook ProDemo Am")
                    .font(.largeTitle)
                    .bold()
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    isActive = true
                }
            }
        }
    }
}

#Preview {
    SplashScreen()
}
