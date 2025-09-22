//
//  HomeView.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @State private var showList = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Ejercicio Productos").font(.title.bold())

                Button {
                    showList = true
                } label: {
                    Text("Leer listado de productos")
                        .frame(maxWidth: .infinity).padding()
                        .background(.blue).foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                if let p = vm.selectedProduct {
                    SelectedProductCard(product: p).padding(.top, 8)
                } else {
                    Text("Aún no has seleccionado un producto.").foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $showList) {
                ProductListView { product in
                    vm.selectedProduct = product
                    showList = false
                }
            }
        }
    }
}
