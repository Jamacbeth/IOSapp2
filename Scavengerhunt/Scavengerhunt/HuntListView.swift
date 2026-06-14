//
//  HuntListView.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

struct HuntListView: View {
    @Bindable var viewModel: HuntViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                // Steel gray gradient background
                LinearGradient.steelBackground
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        ForEach(viewModel.items.indices, id: \.self) { index in
                            HuntItemCard(item: $viewModel.items[index])
                                .modifier(HuntCardStyle())   // Apply dark card style
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Scavenger Hunt")
            .toolbar {
                NavigationLink("Results") {
                    ResultsView(viewModel: viewModel)
                }
            }
        }
    }
}
