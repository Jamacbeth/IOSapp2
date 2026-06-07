//
//  PhotosModal.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI
import PhotosUI

struct PhotosModal: View {
    @Binding var item: HuntItem
    @State private var selectedItems: [PhotosPickerItem] = []
    
    var body: some View {
        PhotosPicker(
            selection: $selectedItems,
            matching: .images
        ) {
            Text("Take Photo")
                .padding()
                .frame(maxWidth: .infinity)
                .background(.blue)
                .foregroundStyle(.white)
                .cornerRadius(8)
        }
        .onChange(of: selectedItems) { newItems in
            guard let first = newItems.first else { return }
            Task {
                if let data = try? await first.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    item.photo = uiImage
                }
            }
        }
    }
}
