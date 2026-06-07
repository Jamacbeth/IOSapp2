//
//  ScavengerhuntApp.swift
//  Scavengerhunt
//
//  Created by Jake on 2026-06-04.
//

import SwiftUI

@main
struct ScavengerHuntApp: App {
    @State var viewModel = HuntViewModel()
    
    var body: some Scene {
        WindowGroup {
            HuntListView(viewModel: viewModel)
        }
    }
}
