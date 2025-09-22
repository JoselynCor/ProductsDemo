//
//  ProductListViewModel.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {
    enum State: Equatable { case idle, loading, loaded([Product]), error(String) }
    @Published private(set) var state: State = .idle
    private let getProducts: GetProductsUseCase

    init(getProducts: GetProductsUseCase) { self.getProducts = getProducts }

    func load() async {
        state = .loading
        do { state = .loaded(try await getProducts.execute()) }
        catch {
            if let e = error as? URLError { state = .error(e.localizedDescription) }
            else if let e = error as? DecodingError { state = .error("Error al decodificar: \(e)") }
            else { state = .error(error.localizedDescription) }
        }
    }
}
