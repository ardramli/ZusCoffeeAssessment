//
//  CartView.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject private var cartStore: CartStore
    @StateObject private var viewModel = CartViewModel()
    @Environment(\.dismiss) private var dismiss

    @State private var showingSuccessAlert = false
    @State private var showingErrorAlert = false
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            Group {
                if cartStore.isEmpty {
                    emptyCartView
                } else {
                    cartContent
                }
            }
            .navigationTitle("Your Cart")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
            .alert("Order Placed!", isPresented: $showingSuccessAlert) {
                Button("OK") {
                    cartStore.clearCart()
                    dismiss()
                }
            } message: {
                Text("Your order has been placed successfully.")
            }
            .alert("Order Failed", isPresented: $showingErrorAlert) {
                Button("Retry") {
                    Task {
                        await viewModel.placeOrder(items: cartStore.items)
                    }
                }
                Button("Cancel", role: .cancel) {
                    viewModel.resetCheckoutState()
                }
            } message: {
                Text(errorMessage)
            }
            .onChange(of: viewModel.checkoutState) { newState in
                switch newState {
                case .success:
                    showingSuccessAlert = true
                case .error(let message):
                    errorMessage = message
                    showingErrorAlert = true
                default:
                    break
                }
            }
        }
    }

    private var emptyCartView: some View {
        VStack(spacing: 16) {
            Image(systemName: "cart")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)

            Text("Your cart is empty")
                .font(.title3)
                .foregroundStyle(.secondary)

            Button("Browse Menu") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var cartContent: some View {
        VStack(spacing: 0) {
            List {
                ForEach(cartStore.items) { item in
                    CartItemRow(
                        item: item,
                        onIncrement: { cartStore.increment(productId: item.productId) },
                        onDecrement: { cartStore.decrement(productId: item.productId) }
                    )
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        cartStore.remove(productId: cartStore.items[index].productId)
                    }
                }
            }
            .listStyle(.insetGrouped)

            VStack(spacing: 12) {
                HStack {
                    Text("Total")
                        .font(.headline)
                    Spacer()
                    Text(cartStore.total, format: .currency(code: "USD"))
                        .font(.title3)
                        .fontWeight(.bold)
                }

                Button {
                    Task {
                        await viewModel.placeOrder(items: cartStore.items)
                    }
                } label: {
                    Group {
                        if viewModel.checkoutState == .processing {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Place Order")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.checkoutState == .processing ? Color.gray : Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(viewModel.checkoutState == .processing)
            }
            .padding()
        }
    }
}
