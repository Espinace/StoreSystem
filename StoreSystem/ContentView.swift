//
//  ContentView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 2
    
    var body: some View {
        TabView(selection: $selectedTab){
            Tab("Produtos", systemImage: "cube.box.fill", value: 0){
                ProductsView()
            }
            
            Tab("Clientes", systemImage: "person.2.fill", value: 1){
                ClientsView()
            }
            
            Tab("Vendas", systemImage: "cart.fill", value: 2){
                SalesView()
            }
            
            Tab("Relatórios", systemImage: "chart.bar.fill", value: 3){
                ReportsView()
            }
            
            Tab("Configurações", systemImage: "gear", value: 4){
                MenuView()
            }
        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

#Preview {
    ContentView()
}
