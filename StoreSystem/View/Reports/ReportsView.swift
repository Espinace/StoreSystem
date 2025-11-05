//
//  ReportsView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//
import SwiftUI

struct ReportsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    SalesSummaryCard(title: "Vendas do Dia", value: "R$ 1.245,90")
                    SalesSummaryCard(title: "Semana Atual", value: "R$ 6.870,00")
                    SalesSummaryCard(title: "Produtos Mais Vendidos", value: "Café Moído, Leite, Pão")
                }
                .padding()
            }
            .navigationTitle("Relatórios")
        }
    }
}
