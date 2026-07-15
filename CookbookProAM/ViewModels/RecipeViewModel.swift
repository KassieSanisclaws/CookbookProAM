//
//  RecipeViewModel.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import Foundation
import Combine

@MainActor
class RecipeViewModel: ObservableObject {
    @Published var recipes: [RecipeModel] = []
    private let recipeService = RecipeService()
    
    func loadRecipes() {
        recipeService.fetchRecipes {
            recipes in
            self.recipes = recipes
        }
        
    }
}
