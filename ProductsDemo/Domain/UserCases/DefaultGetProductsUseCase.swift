//
//  DefaultGetProductsUseCase.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import Foundation

public struct DefaultGetProductsUseCase: GetProductsUseCase {
    private let repository: ProductRepository
    public init(repository: ProductRepository) { self.repository = repository }
    public func execute() async throws -> [Product] { try await repository.fetchProducts() }
}
