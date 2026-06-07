//
//  HuntItemCard.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-07.
//

import SwiftUI

// Card view for showing one scavenger hunt item
struct HuntItemCard: View {
    @Binding var item: HuntItem   // gets a binding so the photo can update

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // main clue text
            Text(item.clue)
                .font(.title3)
                .bold()

            // small hint shown under the clue
            Text("Hint: \(item.hint)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            // show the photo if the user added one
            if let img = item.photo {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 140)
                    .cornerRadius(10)
            }

            // button to add or change the photo
            PhotosModal(item: $item)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))   // light card background
                .shadow(radius: 4)           // small shadow for depth
        )
        .padding(.horizontal)
    }
}
