//
//  ProductsView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import SwiftUI

struct ProductsView: View {
    let sampleProducts: [Product] = [
        Product(name: "Café Especial 250g", price: 29.90, stock: 12),
        Product(name: "Café em Grãos 500g", price: 42.50, stock: 8),
        Product(name: "Leite Integral 1L", price: 6.90, stock: 25),
        Product(name: "Pão Caseiro", price: 10.00, stock: 15),
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(sampleProducts) { product in
                    HStack {
                        Image(systemName: "cube.box.fill")
                            .foregroundStyle(.tint)
                        VStack(alignment: .leading) {
                            Text(product.name)
                                .fontWeight(.semibold)
                            Text("Estoque: \(product.stock)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Text(String(format: "R$ %.2f", product.price))
                            .foregroundColor(.green)
                    }
                }
            }
            .navigationTitle("Produtos")
            .toolbar {
                Button {
                    // ação: adicionar novo produto
                } label: {
                    Image(systemName: "plus.circle.fill")
                }
            }
        }
    }
}

#Preview {
    ProductsView()
}
