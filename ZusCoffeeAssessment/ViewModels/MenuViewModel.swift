//
//  MenuViewModel.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import Foundation
import Combine

enum LoadingState: Equatable {
    case idle
    case loading
    case loaded
    case error(String)
}

final class MenuViewModel: ObservableObject {
    @Published private(set) var categories: [MenuCategory] = []
    @Published private(set) var loadingState: LoadingState = .idle

    private let fetchMenuUseCase: FetchMenuUseCase

    init(fetchMenuUseCase: FetchMenuUseCase = FetchMenuUseCase()) {
        self.fetchMenuUseCase = fetchMenuUseCase
    }

    @MainActor
    func loadMenu() async {
        loadingState = .loading

        do {
            categories = try await fetchMenuUseCase.execute()
            loadingState = .loaded
        } catch {
            loadingState = .error(error.localizedDescription)
        }
    }
}
