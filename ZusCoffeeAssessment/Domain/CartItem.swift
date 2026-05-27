//
//  CartItem.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

struct CartItem: Identifiable, Codable, Equatable {
    let id: UUID
    let productId: Int
    let title: String
    let price: Decimal
    let thumbnailURL: URL?
    var quantity: Int
}
