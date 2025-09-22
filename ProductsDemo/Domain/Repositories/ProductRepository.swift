//
//  ProductRepository.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import Foundation

public protocol ProductRepository {
    func fetchProducts() async throws -> [Product]
}
