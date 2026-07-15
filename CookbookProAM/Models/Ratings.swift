//
//  Ratings.swift
//  CookbookProAM
//
//  Created by Kadeem Cherman on 2026-07-14.
//

import Foundation
import Combine

struct Ratings: Codable,  Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var recipeId: String
    var value: Int
}
