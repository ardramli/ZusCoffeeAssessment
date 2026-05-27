//
//  MenuService.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

protocol MenuService {
    func fetchProducts() async throws -> [ProductDTO]
}

final class APIMenuService: MenuService {
    private let session: URLSession
    private let baseURL = "https://dummyjson.com"

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchProducts() async throws -> [ProductDTO] {
        guard let url = URL(string: "\(baseURL)/products?limit=50") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(ProductsResponse.self, from: data)
        return decoded.products
    }
}
