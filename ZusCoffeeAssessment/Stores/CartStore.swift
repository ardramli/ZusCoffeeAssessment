//
//  CartStore.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation
import Combine

final class CartStore: ObservableObject {
    @Published private(set) var cart: Cart {
        didSet { persist() }
    }

    private let userDefaultsKey = "cart_items"

    init() {
        if let data = UserDefaults.standard.data(forKey: "cart_items"),
           let items = try? JSONDecoder().decode([CartItem].self, from: data) {
            self.cart = Cart(items: items)
        } else {
            self.cart = Cart()
        }
    }

    func add(item: MenuItem) {
        cart.add(item: item)
    }

    func increment(productId: Int) {
        cart.increment(productId: productId)
    }

    func decrement(productId: Int) {
        cart.decrement(productId: productId)
    }

    func remove(productId: Int) {
        cart.remove(productId: productId)
    }

    func quantity(for productId: Int) -> Int {
        cart.quantity(for: productId)
    }

    var total: Decimal { cart.total }
    var totalItemCount: Int { cart.totalItemCount }
    var items: [CartItem] { cart.items }
    var isEmpty: Bool { cart.isEmpty }

    func clearCart() {
        cart = Cart()
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(cart.items) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
    }
}
