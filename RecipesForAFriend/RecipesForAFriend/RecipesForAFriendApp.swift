//
//  RecipesForAFriendApp.swift
//  RecipesForAFriend
//
//  Created by Yanis Berger on 20.03.2026.
//

import SwiftUI
import SwiftData

@main
struct RecipesForAFriendApp: App {



    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: Recipe.self)
    }
}
