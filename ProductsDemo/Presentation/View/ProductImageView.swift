//
//  ProductImageView.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//
import SwiftUI

struct ProductImageView: View {
    let url: URL?
    let size: CGSize

    @State private var uiImage: UIImage?
    @State private var isLoading = false

    var body: some View {
        ZStack {
            if let img = uiImage {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
                    .transition(.opacity)
            } else if isLoading {
                ProgressView()
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .padding(12)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: size.width, height: size.height)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .clipped()
        .task(id: url) { await load() }
    }

    private func load() async {
        guard let url else { await MainActor.run { uiImage = nil }; return }
        await MainActor.run { isLoading = true }
        defer { Task { await MainActor.run { isLoading = false } } }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let img = UIImage(data: data) {
                await MainActor.run { uiImage = img }
            } else {
                await MainActor.run { uiImage = nil }
            }
        } catch {
            print("Error:", error.localizedDescription)
            await MainActor.run { uiImage = nil }
        }
    }
}
