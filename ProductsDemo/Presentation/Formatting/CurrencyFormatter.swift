//
//  CurrencyFormatter.swift
//  ProductsDemo
//
//  Created by Joselyn Cordero on 21/09/25.
//

import Foundation

private enum CurrencyFormatter {
    static let formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.locale = Locale(identifier: "es_MX")
        f.maximumFractionDigits = 2
        f.minimumFractionDigits = 2
        return f
    }()
}

func formatPrice(_ value: Decimal) -> String {
    let number = NSDecimalNumber(decimal: value)
    return CurrencyFormatter.formatter.string(from: number)
        ?? "$\(number)"
}

