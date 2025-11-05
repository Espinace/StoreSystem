//
//  CartSummaryView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI

struct CartSummaryView: View {
    var total: Double
    
    var body: some View {
        HStack {
            Text("Total:")
                .font(.headline)
            Spacer()
            Text(String(format: "R$ %.2f", total))
                .font(.title3)
                .fontWeight(.bold)
            
            Button(action: {
                // ação: finalizar venda
            }) {
                Text("Finalizar")
                    .fontWeight(.semibold)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 20)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .padding(.horizontal)
        .shadow(radius: 2)
        .padding()
    }
}

