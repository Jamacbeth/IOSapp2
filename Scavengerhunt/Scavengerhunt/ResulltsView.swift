//
//  ResulltsView.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

// Screen that shows how many items were found and the reward earned
struct ResultsView: View {
    @Bindable var viewModel: HuntViewModel   // access shared hunt data
    
    var body: some View {
        VStack(spacing: 20) {
            
            // shows how many items the user found
            Text("Items Found: \(viewModel.foundCount)/10")
                .font(.largeTitle)
                .bold()
            
            // shows the reward based on found items
            Text("Reward: \(viewModel.reward)")
                .font(.title2)
                .padding()
            
            
            Button("Submit Results") {
            
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.green)
            .foregroundStyle(.white)
            .cornerRadius(8)
            
            Spacer()   // pushes content to the top
        }
        .padding()
        .navigationTitle("Results")   // title in the nav bar
    }
}
