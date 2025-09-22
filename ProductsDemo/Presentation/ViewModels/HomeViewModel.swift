//
//  HomeViewModel.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var selectedProduct: Product?
}

