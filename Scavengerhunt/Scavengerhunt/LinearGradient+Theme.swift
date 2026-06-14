//
//  LinearGradient+Theme.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-14.
//

import SwiftUI

extension LinearGradient {
    static let steelBackground = LinearGradient(
        colors: [
            Color(red: 0.10, green: 0.12, blue: 0.15),
            Color(red: 0.16, green: 0.20, blue: 0.26)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
