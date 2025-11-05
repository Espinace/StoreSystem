//
//  ClientDetailView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI

struct ClientDetailView: View {
    let client: Client
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(Color("Primary"))
            
            Text(client.name)
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(client.phone)
                .foregroundColor(.secondary)
            
            Divider()
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Total gasto:")
                    .font(.headline)
                Text(String(format: "R$ %.2f", client.totalSpent))
                    .font(.title3)
                    .foregroundColor(.green)
                
                Text("Histórico de compras e observações podem vir aqui.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            .padding()
            
            Spacer()
        }
        .padding()
        .navigationTitle("Cliente")
    }
}