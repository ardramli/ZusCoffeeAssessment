//
//  Cart.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

struct Cart {
    private(set) var items: [CartItem]

    init(items: [CartItem] = []) {
        self.items = items
    }

    mutating func add(item: MenuItem) {
        guard item.isAvailable else { return }

        if let index = items.firstIndex(where: { $0.productId == item.id }) {
            items[index].quantity += 1
        } else {
            let cartItem = CartItem(
                id: UUID(),
                productId: item.id,
                title: item.title,
                price: item.price,
                thumbnailURL: item.thumbnailURL,
                quantity: 1
            )
            items.append(cartItem)
        }
    }

    mutating func increment(productId: Int) {
        guard let index = items.firstIndex(where: { $0.productId == productId }) else { return }
        items[index].quantity += 1
    }

    mutating func decrement(productId: Int) {
        guard let index = items.firstIndex(where: { $0.productId == productId }) else { return }
        if items[index].quantity <= 1 {
            items.remove(at: index)
        } else {
            items[index].quantity -= 1
        }
    }

    mutating func remove(productId: Int) {
        items.removeAll { $0.productId == productId }
    }

    func quantity(for productId: Int) -> Int {
        items.first { $0.productId == productId }?.quantity ?? 0
    }

    var total: Decimal {
        items.reduce(Decimal.zero) { $0 + $1.price * Decimal($1.quantity) }
    }

    var totalItemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var isEmpty: Bool { items.isEmpty }
}
