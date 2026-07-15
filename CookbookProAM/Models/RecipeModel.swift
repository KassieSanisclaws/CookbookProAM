//
//  RecipeModel.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import Foundation
import FirebaseFirestore

struct RecipeModel: Codable, Identifiable {
    @DocumentID var id: String?
    var title: String
    var imageURL: String
    var category: String
    var ingredients: [String]
    var instructions: [String]
    var prepTime: String
    var isFavorite: Bool = false
}

extension RecipeModel {
    static let mockSampleRecipe = RecipeModel(
        id: "1 ",
        title: "Spaghetti Carbonara",
        imageURL: "https://picsum.photos/400",
        category: "Italian",
        ingredients: [
            "Spaghetti",
            "Eggs",
            "Parmesan Cheese",
            "Black Pepper",
            "Onion",
            "Tomatoes",
            "Garlic",
            "Olive Oil",
            "Salt",
            "Basil",
            "Tomato Sauce",
        ],
        instructions: [
            "Boil the spaghetti",
            "Season With Salt and Pepper",
            "Beat the eggs",
            "Mix the ingredients",
            "Prepare the sauce",
            "Serve",
        ],
        prepTime: "35 minutes",
        isFavorite: true 
    )
}
