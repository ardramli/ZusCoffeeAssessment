//
//  PlaceOrderUseCase.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation

enum OrderError: LocalizedError {
    case serverError

    var errorDescription: String? {
        switch self {
        case .serverError:
            return "Something went wrong with your order. Please try again."
        }
    }
}

struct PlaceOrderUseCase {
    func execute(items: [CartItem]) async throws {
        try await Task.sleep(nanoseconds: 1_500_000_000)

        if Double.random(in: 0...1) < 0.1 {
            throw OrderError.serverError
        }
    }
}
