//
//  SalesSummaryCard.swift
//  StoreSystem
//
//  Created by Bruno Amazonas Espinace on 02/11/25.
//


import SwiftUI
import Charts

struct SalesSummaryCard: View {
    var title: String
    var value: String
    
    var body: some View {
//        NavigationStack {
//            VStack {
//                Chart {
//                    ForEach(MockData.dailySales) { stream in
//                        SectorMark(angle: .value("Stream", stream.value),
//                                   innerRadius: .ratio(0.618),
//                                   outerRadius: 100,
//                                   angularInset: 1.0)
////                        SectorMark(angle: .value("Stream", stream.value), angularInset: 2)
////                            .foregroundStyle(by: .value("day", stream.day))
////                            .cornerRadius(6)
////                            .annotation(position: .overlay){
////                                Text("$\(Int(stream.value))")
////                                    .bold()
////                            }
//                    }
//                }
//                .chartLegend(.hidden)
//                .frame(width: 300, height: 300)
//            }
//        }
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.title2.bold())
                .foregroundColor(.primary)
            
            Divider()
            
            HStack {
                Spacer()
                Image(systemName: iconForTitle(title))
                    .font(.system(size: 28))
                    .foregroundColor(.green)
                Spacer()
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
    
    private func iconForTitle(_ title: String) -> String {
        switch title {
        case let t where t.localizedCaseInsensitiveContains("dia"):
            return "sun.max.fill"
        case let t where t.localizedCaseInsensitiveContains("semana"):
            return "calendar"
        case let t where t.localizedCaseInsensitiveContains("produto"):
            return "chart.bar.xaxis"
        default:
            return "chart.bar.fill"
        }
    }
}

struct dailySales: Identifiable {
    let id = UUID()
    let day: String
    let value: Double
    
    
}

struct MockData {
    static var dailySales: [dailySales] = [
        .init(day: "Monday", value: 710.00.rounded()),
        .init(day: "Tuesday", value: 1350),
        .init(day: "Wednesday", value: 930),
        .init(day: "Thursday", value: 1045),
        .init(day: "Friday", value: 1500.37)
    ]
}

#Preview {
    VStack(spacing: 16) {
        SalesSummaryCard(title: "Vendas do Dia", value: "R$ 1.245,90")
        SalesSummaryCard(title: "Semana Atual", value: "R$ 6.870,00")
        SalesSummaryCard(title: "Mes Atual", value: "R$ 31.225,94")
    }
    .padding()
    .background(Color(.systemBackground))
}
