//
//  ShiftRowView.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 13/02/26.
//

import SwiftUI
import SwiftData

struct ShiftRowView: View {
    let shift: Shift
    
    // Status color logic for quick visual identification
    private var statusColor: Color {
        switch shift.isPaid {
        case true: return .green
        case false: return .primary
        }
    }
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            
            // COLUMN 1: TIME INDICATOR
            VStack(alignment: .center, spacing: 2) {
                Text(shift.dateStart.formatted(.dateTime.hour().minute()))
                    .font(.caption)
                    .fontWeight(.bold)
                
                // Vertical line with workplace color
                Capsule()
                    .fill(Color(hex: shift.workplace?.colorHex ?? "#808080"))
                    .frame(width: 3, height: 20)
                
                Text(shift.dateEnd.formatted(.dateTime.hour().minute()))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(width: 50)
            
            // COLUMN 2: WORKPLACE & DETAILS
            VStack(alignment: .leading, spacing: 4) {
                Text(shift.workplace?.name ?? "Unknown Location")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                
                HStack(spacing: 6) {
                    // Icons for special conditions
                    Text("\(12, specifier: "%.1f")h") //shift duration
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // COLUMN 3: EARNINGS & STATUS
            VStack(alignment: .trailing, spacing: 4) {
                Text(980, format: .currency(code: "BRL")) //earnings
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(statusColor)
                
                // Status Badge
                HStack(spacing: 4) {
                    if shift.isPaid == true {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.caption2)
                    }
                    
                    Text(shift.isPaid ? "Pago" : "Pendente")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle()) // Makes the whole row tappable
    }
}

// MARK: - Preview
#Preview {
    List {
        ShiftRowView(shift: Shift(
            start: Date(),
            end: Date().addingTimeInterval(43200),
            workplace: Workplace(name: "Hospital Santa Luzia", colorHex: "#007AFF")
        ))
    }
    .modelContainer(PreviewContainer.container)
}
