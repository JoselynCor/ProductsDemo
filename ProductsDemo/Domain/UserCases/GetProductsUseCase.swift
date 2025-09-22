//
//  GetProductsUseCase.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import Foundation

public protocol GetProductsUseCase {
    func execute() async throws -> [Product]
}
