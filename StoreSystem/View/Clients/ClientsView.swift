//
//  ClientsView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//

import SwiftUI

struct ClientsView: View {
    let sampleClients: [Client] = [
        Client(name: "João da Silva", phone: "(11) 99999-9999", totalSpent: 1249.90),
        Client(name: "Maria Oliveira", phone: "(11) 98888-8888", totalSpent: 840.00),
        Client(name: "Carlos Santos", phone: "(11) 97777-7777", totalSpent: 456.50)
    ]
    
    var body: some View {
        NavigationStack {
                    List {
                        ForEach(sampleClients) { client in
                            NavigationLink(destination: ClientDetailView(client: client)) {
                                HStack {
                                    Image(systemName: "person.crop.circle.fill")
                                        .foregroundColor(.accentColor)
                                    VStack(alignment: .leading) {
                                        Text(client.name)
                                        Text(client.phone)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                        }
                    }
                    .navigationTitle("Clientes")
                }
    }
}

#Preview {
    ClientsView()
}
