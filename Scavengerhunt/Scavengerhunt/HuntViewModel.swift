//
//  HuntViewModel.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

// ViewModel that holds all scavenger hunt data
@Observable
class HuntViewModel {
    
    // list of all 10 hunt items
    var items: [HuntItem] = [
        HuntItem(clue: "Find the red mailbox",
                 hint: "Look near the main street entrance"),
        
        HuntItem(clue: "Locate the old movie poster",
                 hint: "It’s close to the vintage shop window"),
        
        HuntItem(clue: "Find the bookstore cat statue",
                 hint: "Check the children’s reading corner"),
        
        HuntItem(clue: "Find the neon coffee sign",
                 hint: "It glows above a popular café"),
        
        HuntItem(clue: "Find the giant ice cream cone",
                 hint: "Near the dessert shop entrance"),
        
        HuntItem(clue: "Find the vintage camera display",
                 hint: "Inside the photography store"),
        
        HuntItem(clue: "Find the mural with birds",
                 hint: "Painted on a tall brick wall"),
        
        HuntItem(clue: "Find the golden key logo",
                 hint: "Look near the locksmith’s shop"),
        
        HuntItem(clue: "Find the old jukebox",
                 hint: "Inside the retro diner"),
        
        HuntItem(clue: "Find the green bicycle",
                 hint: "Leaning near the bike rack")
    ]
    
    // how many items the user has found (photo added)
    var foundCount: Int {
        items.filter { $0.found }.count
    }
    
    // reward text based on how many items were found
    var reward: String {
        if foundCount == 10 {
            return "20% discount + entry into $5000 draw"
        } else if foundCount >= 7 {
            return "20% discount"
        } else if foundCount >= 5 {
            return "10% discount"
        } else {
            return "No reward"
        }
    }
}

