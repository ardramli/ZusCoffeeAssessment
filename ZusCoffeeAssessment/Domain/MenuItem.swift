//
//  MenuItem.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

struct MenuItem: Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String
    let price: Decimal
    let category: String
    let thumbnailURL: URL?
    let stock: Int

    var isAvailable: Bool { stock > 0 }
}

struct MenuCategory: Identifiable {
    let name: String
    let items: [MenuItem]

    var id: String { name }
}
