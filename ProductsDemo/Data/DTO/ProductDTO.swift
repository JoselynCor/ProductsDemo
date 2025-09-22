//
//  ProductDTO.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import Foundation

struct ProductDTO: Decodable {
    let id: String
    let name: String
    let category: String
    let imageURL: URL?
    let sku: String?
    let precioRegular: Decimal?
    let precioFinal: Decimal?
    let precioCredito: Decimal?
    let porcentajeDescuento: Decimal?
    let abonosSemanales: [AbonoDTO]?

    struct AbonoDTO: Decodable {
        let plazo: Int?
        let precio: Decimal?
        let montoAbono: Decimal?

        init(from decoder: Decoder) throws {
            let c = try decoder.container(keyedBy: DynamicCodingKeys.self)
            plazo = try? c.decode(Int.self, forKey: .init(stringValue: "plazo")!)
            precio = ProductDTO.readDecimal(c, "precio")
            montoAbono = ProductDTO.readDecimal(c, "montoAbono")
        }
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: DynamicCodingKeys.self)

        id = try c.decodeOne(of: ["id","sku","productId","codigo","codigoProducto"], as: String.self)
        name = try c.decodeOne(of: ["nombre","name","title","descripcion","descripcionCorta"], as: String.self)

        category = (try? c.decodeOne(of: ["codigoCategoria","categoria","category"], as: String.self)) ?? "Sin categoría"
        if let arr = try? c.decode([String].self, forKey: .init(stringValue: "urlImagenes")!),
           let first = arr.first {
            imageURL = URL(string: first)
        } else {
            imageURL = nil
        }
        sku = try? c.decode(String.self, forKey: .init(stringValue: "sku")!)
        precioRegular = ProductDTO.readDecimal(c, "precioRegular")
        precioFinal   = ProductDTO.readDecimal(c, "precioFinal")
        precioCredito = ProductDTO.readDecimal(c, "precioCredito")
        porcentajeDescuento = ProductDTO.readDecimal(c, "porcentajeDescuento")
        abonosSemanales = try? c.decode([AbonoDTO].self, forKey: .init(stringValue: "abonosSemanales")!)
    }

    private static func readDecimal(_ c: KeyedDecodingContainer<DynamicCodingKeys>, _ key: String) -> Decimal? {
        let k = DynamicCodingKeys(stringValue: key)!
        if let d = try? c.decode(Decimal.self, forKey: k) { return d }
        if let i = try? c.decode(Int.self, forKey: k) { return Decimal(i) }
        if let dbl = try? c.decode(Double.self, forKey: k) { return Decimal(dbl) }
        if let s = try? c.decode(String.self, forKey: k), let d = Decimal(string: s.replacingOccurrences(of: ",", with: ".")) { return d }
        return nil
    }
}

struct DynamicCodingKeys: CodingKey {
    var stringValue: String; init?(stringValue: String) { self.stringValue = stringValue }
    var intValue: Int? { nil }; init?(intValue: Int) { nil }
}

extension KeyedDecodingContainer where K == DynamicCodingKeys {
    func decodeOne<T: Decodable>(of keys: [String], as: T.Type) throws -> T {
        for k in keys { if let dk = DynamicCodingKeys(stringValue: k), contains(dk) { return try decode(T.self, forKey: dk) } }
        throw DecodingError.keyNotFound(DynamicCodingKeys(stringValue: keys.first!)!, .init(codingPath: codingPath, debugDescription: "Missing keys \(keys)"))
    }
}
