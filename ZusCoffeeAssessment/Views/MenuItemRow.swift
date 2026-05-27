//
//  MenuItemRow.swift
//  ZusCoffeeAssessment
//
//  Created by Ard Ramli on 27/05/2026.
//

import SwiftUI

struct MenuItemRow: View {
    let item: MenuItem
    let quantity: Int
    let onAdd: () -> Void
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
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)

                Text(item.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                if item.isAvailable {
                    Text(item.price, format: .currency(code: "USD"))
                        .font(.subheadline)
                        .fontWeight(.semibold)
                } else {
                    Text("Unavailable")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }

            Spacer()

            if item.isAvailable {
                if quantity == 0 {
                    Button(action: onAdd) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .buttonStyle(.borderless)
                } else {
                    HStack(spacing: 12) {
                        Button(action: onDecrement) {
                            Image(systemName: "minus.circle")
                        }
                        .buttonStyle(.borderless)
                        Text("\(quantity)")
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
        .opacity(item.isAvailable ? 1.0 : 0.5)
    }
}
