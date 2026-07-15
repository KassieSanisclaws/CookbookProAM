//
//  RecipeService.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-13.
//

import FirebaseFirestore

class RecipeService {
    private let db = Firestore.firestore()
    
    func fetchRecipes (
        completion: @escaping ([RecipeModel]) -> Void
        ) {
            db.collection("recipesDemoAM")
                .getDocuments {
                    snapShot, error in
                    guard let documents = snapShot?.documents else {
                        print(error?.localizedDescription ?? "")
                          completion([])
                        return
                    }
                    let recipes = documents.compactMap {
                        try? $0.data(as: RecipeModel.self)
                    }
                    completion(recipes)
                }
        }
}
