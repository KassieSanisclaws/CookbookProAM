//
//  RecipeCard.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import SwiftUI

struct RecipeCard: View {
    let recipe: RecipeModel
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: recipe.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 200)
            .frame(maxWidth: .infinity)
            .clipped()
            
            Text(recipe.title)
                .font(.headline)
        }
        .background(Color.mint)
        .cornerRadius(20)
        .shadow(radius: 5)
    }
}

#Preview {
    RecipeCard(recipe: .mockSampleRecipe)
}
