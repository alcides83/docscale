//
//  NextShiftCard.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 13/02/26.
//

import SwiftUI

struct NextShiftCard: View {
    let shift: Shift
    
    var body: some View {
        ZStack {
            // Fundo Colorido com Gradiente
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(hex: shift.workplace?.colorHex ?? "#007AFF"),
                            Color(hex: shift.workplace?.colorHex ?? "#007AFF").opacity(0.7)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                // Header do Card
                HStack {
                    Image(systemName: "clock.fill")
                        .opacity(0.8)
                    Text("PRÓXIMO PLANTÃO")
                        .font(.caption).bold().tracking(1.0)
                    Spacer()
                    // Badge de Horário
                    Text(shift.dateStart.formatted(date: .omitted, time: .shortened))
                        .font(.headline)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(.ultraThinMaterial)
                        .cornerRadius(8)
                }
                
                Spacer()
                
                // Nome do Hospital
                Text(shift.workplace?.name ?? "Local Desconhecido")
                    .font(.title).bold()
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                
                // Rodapé do Card
                HStack {
                    Label(
                        shift.dateStart.formatted(.dateTime.weekday(.wide).day().month()),
                        systemImage: "calendar"
                    )
                    Spacer()
                    // Estimativa de Ganho (Motivação!)
                    Text(999, format: .currency(code: "BRL"))
                        .font(.headline)
                }
                .font(.subheadline)
                .opacity(0.9)
            }
            .padding(20)
            .foregroundColor(.white) // Força texto branco
        }
        .frame(height: 180) // Tamanho fixo agradável
    }
}
