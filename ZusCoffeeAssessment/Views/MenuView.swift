//
//  MenuView.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import SwiftUI

struct MenuView: View {
    @StateObject private var viewModel = MenuViewModel()
    @EnvironmentObject private var cartStore: CartStore
    @State private var showingCart = false

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.loadingState {
                case .idle, .loading:
                    ProgressView("Loading menu...")

                case .loaded:
                    menuList

                case .error(let message):
                    errorView(message: message)
                }
            }
            .navigationTitle("Zus Coffee")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingCart = true
                    } label: {
                        Image(systemName: cartStore.isEmpty ? "cart" : "cart.fill")
                            .overlay(alignment: .topTrailing) {
                                if cartStore.totalItemCount > 0 {
                                    Text("\(cartStore.totalItemCount)")
                                        .font(.caption2)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                        .padding(4)
                                        .background(Color.red, in: Circle())
                                        .offset(x: 8, y: -8)
                                }
                            }
                    }
                }
            }
            .sheet(isPresented: $showingCart) {
                CartView()
                    .environmentObject(cartStore)
            }
        }
        .task {
            if viewModel.loadingState == .idle {
                await viewModel.loadMenu()
            }
        }
    }

    private var menuList: some View {
        List {
            ForEach(viewModel.categories) { category in
                Section(header: Text(category.name)) {
                    ForEach(category.items) { item in
                        MenuItemRow(
                            item: item,
                            quantity: cartStore.quantity(for: item.id),
                            onAdd: { cartStore.add(item: item) },
                            onIncrement: { cartStore.increment(productId: item.id) },
                            onDecrement: { cartStore.decrement(productId: item.id) }
                        )
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundStyle(.secondary)

            Text(message)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Retry") {
                Task {
                    await viewModel.loadMenu()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
