//
//  ProductCardView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI

struct ProductCardView: View {
    let product: Product
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "cube.box.fill")
                .resizable()
                .scaledToFit()
                .frame(height: 50)
                .foregroundStyle(Color("Primary"))
            
            Text(product.name)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
                .lineLimit(2)
            
            Text(String(format: "R$ %.2f", product.price))
                .font(.caption)
                .foregroundColor(.green)
            
            Text("Estoque: \(product.stock)")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(.white)
        .cornerRadius(12)
        .shadow(radius: 3)
        .padding(4)
    }
}
let sampleProducts: [Product] = [
    Product(name: "Café Especial 250g", price: 29.90, stock: 12),
    Product(name: "Café em Grãos 500g", price: 42.50, stock: 8),
    Product(name: "Leite Integral 1L", price: 6.90, stock: 25),
    Product(name: "Pão Caseiro", price: 10.00, stock: 15),
]

