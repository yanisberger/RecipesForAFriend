//
//  Recipes.swift
//  RecipesForAFriend
//
//  Created by Yanis Berger on 20.03.2026.
//

import SwiftUI
import SwiftData

enum RecipeCategory: String, CaseIterable, Codable {
    case öppisLiechts = "Öppis liechts"
    case öppisSchwärs = "Öppis schwärs"
    case öppisSüesses = "Öppis süesses"
    case öppiszTrinke = "Öppis ztrinke"
    
    var sfSymbol:String{
        switch self{
        case    .öppisLiechts: return "fork.knife"
        case    .öppisSchwärs: return "flame.fill"
        case    .öppisSüesses: return "birthday.cake.fill"
        case    .öppiszTrinke: return "wineglass.fill"
        }
    }
}

@Model
final class Recipe{
    var id: UUID
        var title: String
        var category: String
        var ingredients: [String]
        var instructions: [String]
        var prepTime: Int       // minutes
        var cookTime: Int       // minutes
        var servings: Int
        var notes: String
        var story: String
        var photos: [Data]      // stored as raw image bytes
        var createdAt: Date
    
    init(
            title: String = "",
            category: String = RecipeCategory.öppisSchwärs.rawValue,
            ingredients: [String] = [],
            instructions: [String] = [],
            prepTime: Int = 0,
            cookTime: Int = 0,
            servings: Int = 2,
            notes: String = "",
            story: String = "",
            photos: [Data] = []
    ){
        self.id           = UUID()
                self.title        = title
                self.category     = category
                self.ingredients  = ingredients
                self.instructions = instructions
                self.prepTime     = prepTime
                self.cookTime     = cookTime
                self.servings     = servings
                self.notes        = notes
                self.story        = story
                self.photos       = photos
                self.createdAt    = Date()
    }
        
        var totalTime: Int { prepTime + cookTime }
        
        var categoryEnum: RecipeCategory {
            RecipeCategory(rawValue: category) ?? .öppisSchwärs
        }
        
        var formattedTotalTime: String { format(minutes: totalTime) }
        var formattedPrepTime: String  { format(minutes: prepTime)  }
        var formattedCookTime: String  { format(minutes: cookTime)  }
        
        private func format(minutes: Int) -> String {
            guard minutes > 0 else { return "—" }
            if minutes < 60 { return "\(minutes) min" }
            let h = minutes / 60
            let m = minutes % 60
            return m == 0 ? "\(h) h" : "\(h) h \(m) m"
        }
    
}

