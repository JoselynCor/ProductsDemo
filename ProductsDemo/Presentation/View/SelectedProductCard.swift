//
//  SelectedProductCard.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import SwiftUI

struct SelectedProductCard: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                ProductImageView(url: product.imageURL, size: .init(width: 80, height: 80))
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name).font(.headline)
                    Text(product.category).font(.caption).foregroundStyle(.secondary)
                    Text(formatPrice(product.price)).font(.title3.bold())
                }
            }

            Divider().padding(.vertical, 4)

            if let sku = product.sku { LabeledContent("SKU", value: sku) }
            if let pr = product.precioRegular { LabeledContent("Precio regular", value: formatPrice(pr)) }
            if let pf = product.precioFinal { LabeledContent("Precio final", value: formatPrice(pf)) }
            if let pc = product.precioCredito { LabeledContent("Precio crédito", value: formatPrice(pc)) }
            if let d = product.porcentajeDescuento {
                LabeledContent("Descuento", value: "\(NSDecimalNumber(decimal: d))%")
            }

            if let abonos = product.abonosSemanales, !abonos.isEmpty {
                Text("Abonos semanales").font(.subheadline.bold())
                ForEach(abonos) { a in
                    HStack {
                        Text("Plazo: \(a.plazo)")
                        Spacer()
                        if let monto = a.montoAbono {
                            Text("Abono: \(formatPrice(monto))")
                        } else if let p = a.precio {
                            Text("Precio: \(formatPrice(p))")
                        }
                    }
                    .font(.footnote)
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 1)
    }
}
