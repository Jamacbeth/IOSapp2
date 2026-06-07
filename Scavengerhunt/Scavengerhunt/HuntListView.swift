//
//  HuntListView.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

// Main screen that shows all scavenger hunt items as cards
struct HuntListView: View {
    @Bindable var viewModel: HuntViewModel   // shared data for all items
    
    var body: some View {
        NavigationStack {                    // handles navigation in the app
            ScrollView {                     // lets the user scroll through cards
                VStack(spacing: 20) {        // space between each card
                    ForEach(viewModel.items.indices, id: \.self) { index in
                        HuntItemCard(item: $viewModel.items[index])   // one card per item
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Scavenger Hunt")   // title at the top
            .toolbar {
                // button to go to the results screen
                NavigationLink("Results") {
                    ResultsView(viewModel: viewModel)
                }
            }
        }
    }
}

