//
//  HuntCardStyle.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-14.
//

import SwiftUI

struct HuntCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(20)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.18, green: 0.20, blue: 0.25),
                                Color(red: 0.12, green: 0.14, blue: 0.18)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .shadow(color: .black.opacity(0.4), radius: 12, x: 0, y: 6)
            .padding(.horizontal)
            .padding(.vertical, 4)
    }
}
