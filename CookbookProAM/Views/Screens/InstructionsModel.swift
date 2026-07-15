//
//  InstructionsModel.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import SwiftUI

struct InstructionsModel: View {
    let recipe: RecipeModel
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(recipe.instructions.indices, id: \.self)
                { index in
                    Text("\(index + 1). \(recipe.instructions[index])")
                }
            }
            .navigationTitle("Instructions")
        }
    }
}

#Preview {
    InstructionsModel(recipe: .mockSampleRecipe)
}
