//
//  HTTPClient.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation
protocol HTTPClient { func get(from url: URL) async throws -> (Data, URLResponse) }
