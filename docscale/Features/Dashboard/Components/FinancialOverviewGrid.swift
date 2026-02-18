//
//  FinancialOverviewGrid.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 13/02/26.
//

import SwiftUI

struct FinancialOverviewGrid: View {
    let shifts: [Shift]
    
    // Calcula ganhos do mês atual
    var currentMonthTotal: Double {
        let now = Date()
        let calendar = Calendar.current
        return shifts.filter {
            calendar.isDate($0.dateStart, equalTo: now, toGranularity: .month)
        }.reduce(0) { accumulator, shift in
            return accumulator + shift.netEarnings // O 'return' resolve o aviso
        }
    }
    
    // Conta quantos plantões faltam este mês
    var pendingShiftsCount: Int {
        let now = Date()
        let calendar = Calendar.current
        return shifts.filter {
            calendar.isDate($0.dateStart, equalTo: now, toGranularity: .month) &&
            $0.dateStart > now
        }.count
    }

    var body: some View {
        HStack(spacing: 15) {
            // Card 1: Ganho Mensal
            VStack(alignment: .leading) {
                Text("Faturamento")
                    .font(.caption).foregroundColor(.secondary)
                Text(currentMonthTotal, format: .currency(code: "BRL"))
                    .font(.title3).bold()
                    .foregroundColor(.primary)
                Text("Este mês")
                    .font(.caption2).foregroundColor(.green)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
            
            // Card 2: Contagem
            VStack(alignment: .leading) {
                Text("Escala")
                    .font(.caption).foregroundColor(.secondary)
                Text("\(pendingShiftsCount) plantões")
                    .font(.title3).bold()
                    .foregroundColor(.primary)
                Text("Restantes")
                    .font(.caption2).foregroundColor(.blue)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
        }
    }
}
