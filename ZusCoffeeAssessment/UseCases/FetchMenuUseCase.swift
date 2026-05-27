//
//  FetchMenuUseCase.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

struct FetchMenuUseCase {
    private let service: MenuService

    init(service: MenuService = APIMenuService()) {
        self.service = service
    }

    func execute() async throws -> [MenuCategory] {
        let dtos = try await service.fetchProducts()

        let items = dtos.map { dto in
            MenuItem(
                id: dto.id,
                title: dto.title,
                description: dto.description,
                price: Decimal(dto.price),
                category: dto.category,
                thumbnailURL: URL(string: dto.thumbnail),
                stock: dto.stock
            )
        }

        let grouped = Dictionary(grouping: items, by: \.category)

        return grouped
            .map { key, value in
                let displayName = key
                    .replacingOccurrences(of: "-", with: " ")
                    .capitalized
                return MenuCategory(name: displayName, items: value)
            }
            .sorted { $0.name < $1.name }
    }
}
