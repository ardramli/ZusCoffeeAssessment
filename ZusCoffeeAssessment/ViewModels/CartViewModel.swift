//
//  CartViewModel.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation
import Combine

enum CheckoutState: Equatable {
    case idle
    case processing
    case success
    case error(String)
}

final class CartViewModel: ObservableObject {
    @Published private(set) var checkoutState: CheckoutState = .idle

    private let placeOrderUseCase: PlaceOrderUseCase

    init(placeOrderUseCase: PlaceOrderUseCase = PlaceOrderUseCase()) {
        self.placeOrderUseCase = placeOrderUseCase
    }

    @MainActor
    func placeOrder(items: [CartItem]) async {
        checkoutState = .processing

        do {
            try await placeOrderUseCase.execute(items: items)
            checkoutState = .success
        } catch {
            checkoutState = .error(error.localizedDescription)
        }
    }

    @MainActor
    func resetCheckoutState() {
        checkoutState = .idle
    }
}
