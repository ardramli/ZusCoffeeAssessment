//
//  ZusCoffeeAssessmentApp.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import SwiftUI

@main
struct ZusCoffeeAssessmentApp: App {
    @StateObject private var cartStore = CartStore()

    var body: some Scene {
        WindowGroup {
            MenuView()
                .environmentObject(cartStore)
        }
    }
}
