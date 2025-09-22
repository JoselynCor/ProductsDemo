//
//  RemoteProductRepository.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation

final class RemoteProductRepository: ProductRepository {
    private let client: HTTPClient
    private let endpoint: URL
    private let decoder = JSONDecoder()

    init(client: HTTPClient, endpoint: URL) {
        self.client = client; self.endpoint = endpoint
    }

    func fetchProducts() async throws -> [Product] {
        let (data, response) = try await client.get(from: endpoint)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        if let txt = String(data: data, encoding: .utf8) {
            print(" JSON recibido:", txt.prefix(2000))
        }

        if let dtos = try? decoder.decode([ProductDTO].self, from: data) {
            return dtos.map { Product(dto: $0) }
        }

        struct ResultadoWrap: Decodable {
            let resultado: Resultado
            struct Resultado: Decodable {
                let productos: [ProductDTO]
            }
        }
        if let w = try? decoder.decode(ResultadoWrap.self, from: data) {
            return w.resultado.productos.map { Product(dto: $0) }
        }

        struct W1: Decodable { let items: [ProductDTO] }
        if let w = try? decoder.decode(W1.self, from: data) { return w.items.map { Product(dto: $0) } }

        struct W2: Decodable { let products: [ProductDTO] }
        if let w = try? decoder.decode(W2.self, from: data) { return w.products.map { Product(dto: $0) } }

        struct W3: Decodable { let data: [ProductDTO] }
        if let w = try? decoder.decode(W3.self, from: data) { return w.data.map { Product(dto: $0) } }

        struct W4: Decodable { let results: [ProductDTO] }
        if let w = try? decoder.decode(W4.self, from: data) { return w.results.map { Product(dto: $0) } }

        struct W5: Decodable { let content: [ProductDTO] }
        if let w = try? decoder.decode(W5.self, from: data) { return w.content.map { Product(dto: $0) } }

        struct W6: Decodable { let payload: [ProductDTO] }
        if let w = try? decoder.decode(W6.self, from: data) { return w.payload.map { Product(dto: $0) } }

        struct W7: Decodable { let productList: [ProductDTO] }
        if let w = try? decoder.decode(W7.self, from: data) { return w.productList.map { Product(dto: $0) } }

        if let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
           let anyArray = root.values.first(where: { $0 is [[String: Any]] }) as? [[String: Any]] {
            let redata = try JSONSerialization.data(withJSONObject: anyArray, options: [])
            let dtos = try decoder.decode([ProductDTO].self, from: redata)
            return dtos.map { Product(dto: $0) }
        }

        throw DecodingError.typeMismatch([ProductDTO].self,
            .init(codingPath: [], debugDescription: "JSON shape inesperada"))
    }

}
