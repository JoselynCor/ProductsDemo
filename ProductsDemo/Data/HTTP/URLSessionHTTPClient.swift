//
//  URLSessionHTTPClient.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation
final class URLSessionHTTPClient: HTTPClient {
    func get(from url: URL) async throws -> (Data, URLResponse) {
        try await URLSession.shared.data(from: url)
    }
}
