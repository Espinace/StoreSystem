//
//  SearchBarView.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI

struct SearchBarView: View {
    var placeholder: String
    @State private var searchText = ""
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            TextField(placeholder, text: $searchText)
                .textFieldStyle(.plain)
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}