//
//  Product.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import Foundation

// MARK: - Produto
struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let stock: Int
}
