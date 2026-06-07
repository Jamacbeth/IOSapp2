//
//  huntItem.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

// Model for one scavenger hunt item
struct HuntItem: Identifiable {
    let id = UUID()          // unique ID for SwiftUI lists
    let clue: String         // main clue the user sees
    let hint: String         // small extra hint for help
    var photo: UIImage? = nil  // photo user takes (optional)
    
    // true when a photo has been added
    var found: Bool {
        photo != nil
    }
}
