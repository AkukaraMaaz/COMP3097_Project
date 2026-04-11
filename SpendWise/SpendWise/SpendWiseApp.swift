//
//  SpendWiseApp.swift
//  SpendWise
//
//  Created by Tech on 2026-03-17.
//

import SwiftUI

@main
struct SpendWiseApp: App {
    @StateObject private var viewModel = ExpenseViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
