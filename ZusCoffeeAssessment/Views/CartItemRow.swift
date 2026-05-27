//
//  CartItemRow.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import SwiftUI

struct CartItemRow: View {
    let item: CartItem
    let onIncrement: () -> Void
    let onDecrement: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: item.thumbnailURL) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 50, height: 50)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)

                Text(item.price * Decimal(item.quantity), format: .currency(code: "USD"))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 12) {
                Button(action: onDecrement) {
                    Image(systemName: "minus.circle")
                }
                .buttonStyle(.borderless)
                Text("\(item.quantity)")
                    .font(.body)
                    .fontWeight(.medium)
                    .frame(minWidth: 20)
                Button(action: onIncrement) {
                    Image(systemName: "plus.circle")
                }
                .buttonStyle(.borderless)
            }
            .font(.title3)
        }
    }
}
