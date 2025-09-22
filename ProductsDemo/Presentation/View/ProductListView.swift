//
//  ProductListView.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import SwiftUI

private let endpoint = URL(string: "http://alb-dev-ekt-875108740.us-east-1.elb.amazonaws.com/apps/moviles/caso-practico/plp")!

struct ProductListView: View {
    @StateObject private var vm: ProductListViewModel = {
        let repo = RemoteProductRepository(client: URLSessionHTTPClient(), endpoint: endpoint)
        let uc = DefaultGetProductsUseCase(repository: repo)
        return ProductListViewModel(getProducts: uc)
    }()

    let onSelect: (Product) -> Void

    var body: some View {
        VStack {
            switch vm.state {
            case .idle, .loading:
                ProgressView("Cargando…").task { await vm.load() }
            case .error(let msg):
                VStack(spacing: 12) {
                    Text("Ocurrió un error").font(.headline)
                    Text(msg).multilineTextAlignment(.center).foregroundStyle(.secondary)
                    Button("Reintentar") { Task { await vm.load() } }
                }.padding()
            case .loaded(let products):
                if products.isEmpty {
                    ContentUnavailableView("Sin resultados", systemImage: "tray")
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(products) { product in
                                ProductCard(product: product) { onSelect(product) }
                                    .padding(.horizontal)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Productos")
    }
}
