//
//  HeaderView.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 13/02/26.
//

import SwiftUI

struct HeaderView: View {
    // Pega a hora do dia para dar Bom dia/Boa tarde
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 6..<12: return "Good morning"
        case 12..<18: return "Boa tarde"
        default: return "Boa noite"
        }
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(Date().formatted(date: .complete, time: .omitted).capitalized)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                
                Text("\(greeting), Doutor(a)") // Pode personalizar com nome do user depois
                    .font(.largeTitle)
                    .bold()
            }
            Spacer()
            // Aqui poderia ir a foto do perfil ou botão de Ajustes
            Image(systemName: "person.crop.circle")
                .font(.largeTitle)
                .foregroundColor(.gray)
        }
    }
}

struct EmptyStateCard: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "calendar.badge.plus")
                .font(.system(size: 40))
                .foregroundColor(.blue)
            Text("Sem plantões agendados")
                .font(.headline)
            Text("Toque no + para adicionar sua escala e começar a controlar seus ganhos.")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 180)
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(20)
        // Adicione um tap gesture aqui para abrir a sheet de adicionar
    }
}
