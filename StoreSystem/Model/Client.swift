//
//  Client.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//
import Foundation

struct Client: Identifiable {
    let id = UUID()
    let name: String
    let phone: String
    let totalSpent: Double
}
