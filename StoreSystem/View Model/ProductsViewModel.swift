//
//  ProductsViewModel.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI
import Combine

@MainActor
final class ProductsViewModel: ObservableObject {
    
    let sampleProducts: [Product] = [
        Product(name: "Café Especial 250g", price: 29.90, stock: 12),
        Product(name: "Café em Grãos 500g", price: 42.50, stock: 8),
        Product(name: "Leite Integral 1L", price: 6.90, stock: 25),
        Product(name: "Pão Caseiro", price: 10.00, stock: 15),
    ]
    @Published var products: [Product] = []
    @Published var searchText: String = ""
    
    private var allProducts: [Product] = []
    
    init() {
        loadProducts()
    }
    
    func loadProducts() {
        // Em um app real, isso pode vir de uma API ou banco local
        allProducts = sampleProducts
        products = allProducts
    }
    
    func filterProducts() {
        if searchText.isEmpty {
            products = allProducts
        } else {
            products = allProducts.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
}
