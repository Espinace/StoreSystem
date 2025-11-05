//
//  MenuView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Usuário") {
                    Label("Perfil", systemImage: "person.crop.circle")
                    Label("Alterar Senha", systemImage: "key.fill")
                }
                Section("Sistema") {
                    Label("Configurações", systemImage: "gearshape.fill")
                    Label("Suporte", systemImage: "questionmark.circle.fill")
                    Label("Sobre o App", systemImage: "info.circle.fill")
                }
            }
            .navigationTitle("Menu")
        }
    }
}

#Preview {
    MenuView()
}
