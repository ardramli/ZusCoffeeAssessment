//
//  ProductDTO.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

struct ProductsResponse: Codable {
    let products: [ProductDTO]
    let total: Int
    let skip: Int
    let limit: Int
}

struct ProductDTO: Codable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let category: String
    let stock: Int
    let availabilityStatus: String
    let thumbnail: String
}
