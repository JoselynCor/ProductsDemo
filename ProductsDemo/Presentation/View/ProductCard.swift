//
//  ProductCard.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import SwiftUI

struct ProductCard: View {
    let product: Product
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: 12) {
                ProductImageView(url: product.imageURL, size: .init(width: 96, height: 96))

                VStack(alignment: .leading, spacing: 6) {
                    Text(product.name).font(.headline).multilineTextAlignment(.leading)
                    Text(product.category).font(.caption).foregroundStyle(.secondary)
                    Text(formatPrice(product.price)).font(.title3.bold()).padding(.top, 4)
                }
                Spacer(minLength: 0)
            }
            .padding(12)
            .background(.thinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(radius: 1)
        }
    }

    private func formatPrice(_ v: Decimal) -> String {
        let nf = NumberFormatter(); nf.numberStyle = .currency; nf.locale = Locale(identifier: "es_MX")
        return nf.string(from: v as NSDecimalNumber) ?? "$0.00"
    }
}
