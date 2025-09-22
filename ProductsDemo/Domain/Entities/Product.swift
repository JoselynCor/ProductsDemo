//
//  Product.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation


public struct Product: Identifiable, Equatable {
    public let id: String
    public let name: String
    public let price: Decimal
    public let category: String
    public let imageURL: URL?
    public let sku: String?
    public let precioRegular: Decimal?
    public let precioFinal: Decimal?
    public let precioCredito: Decimal?
    public let porcentajeDescuento: Decimal?
    public let abonosSemanales: [WeeklyPayment]?

    public struct WeeklyPayment: Identifiable, Equatable {
        public var id: Int { plazo }
        public let plazo: Int
        public let precio: Decimal?
        public let montoAbono: Decimal?
    }
}

extension Product {
    init(dto: ProductDTO) {
        let precioLista: Decimal = dto.precioFinal
            ?? dto.precioCredito
            ?? dto.abonosSemanales?.first?.precio
            ?? 0

        self.init(
            id: dto.id,
            name: dto.name,
            price: precioLista,
            category: dto.category,
            imageURL: dto.imageURL,
            sku: dto.sku,
            precioRegular: dto.precioRegular,
            precioFinal: dto.precioFinal,
            precioCredito: dto.precioCredito,
            porcentajeDescuento: dto.porcentajeDescuento,
            abonosSemanales: dto.abonosSemanales?.map {
                .init(plazo: $0.plazo ?? 0, precio: $0.precio, montoAbono: $0.montoAbono)
            }
        )
    }
}

