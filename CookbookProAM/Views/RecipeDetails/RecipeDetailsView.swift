//
//  RecipeDetailsView.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import SwiftUI

struct RecipeDetailsView: View {
    let recipe: RecipeModel
    @State private var showInstructions = false
    
    var body: some View {
        ScrollView {
            AsyncImage(url: URL(string: recipe.imageURL))
            { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 250)
            
            VStack(alignment: .leading) {
                Text(recipe.title)
                    .font(.largeTitle)
                Text("prep Time: \(recipe.prepTime)")
                Text("Ingredients")
                    .font(.headline)
                ForEach(recipe.ingredients, id: \.self) {
                    Text("* \($0)")
                }
                Button("View Instructions") {
                    showInstructions = true
                }
            }
        }
        .sheet(isPresented: $showInstructions) {
            InstructionsModel(recipe: recipe)
        }
    }
}

#Preview {
    RecipeDetailsView(recipe: .mockSampleRecipe)
}
