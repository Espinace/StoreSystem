//
//  SalesView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import SwiftUI

struct SalesView: View {
    let sampleProducts: [Product] = [
        Product(name: "Café Especial 250g", price: 29.90, stock: 12),
        Product(name: "Café em Grãos 500g", price: 42.50, stock: 8),
        Product(name: "Leite Integral 1L", price: 6.90, stock: 25),
        Product(name: "Pão Caseiro", price: 10.00, stock: 15),
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                SearchBarView(placeholder: "Buscar produto ou cliente")
                
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))]) {
                        ForEach(sampleProducts) { product in
                            ProductCardView(product: product)
                        }
                    }
                }
                
                // Carrinho fixo no rodapé
                CartSummaryView(total: 249.90)
            }
            .navigationTitle("Vendas")
        }
        }
    }

#Preview {
    SalesView()
}
