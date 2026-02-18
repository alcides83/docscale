//
//  PreviewContainer.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 25/01/26.
//

import Foundation
import SwiftData

/// Mock data provider for SwiftUI Preview
struct PreviewContainer {
    /// Container configured only in memory to avoid persistence on disk during previews
    @MainActor
    static var container: ModelContainer = {
        do {
            // In-memory configuration
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try ModelContainer(for: Shift.self, Workplace.self, configurations: config)
            
            // Add sample data
            insertSampleData(into: container)
            
            return container
        } catch {
            fatalError("Error creating PreviewContainer: \(error.localizedDescription)")
        }
    }()
    
    /// Mass insert of mock (realistic) data to test UI
    @MainActor
    private static func insertSampleData(into container: ModelContainer) {
        let context = container.mainContext
        
        // 1. Create workplaces
        let santaLuzia = Workplace(name: "Hosp. Santa Luzia", colorHex: "#007AFF")
        let clinicaSaoJose = Workplace(name: "Clínica São José", colorHex: "#34C759")
        let prontoSocorro = Workplace(name: "PS Central", colorHex: "#FF9500")
        
        [santaLuzia, clinicaSaoJose, prontoSocorro].forEach { context.insert($0) }
        
        // 2. Create shifts
        let now = Date()
        let calendar = Calendar.current
        
        // Past shift (paid)
        let lastWeek = calendar.date(byAdding: .day, value: -7, to: now)!
        let shift1 = Shift(start: lastWeek, end: calendar.date(byAdding: .hour, value: 12, to: lastWeek)!, workplace: santaLuzia)
        shift1.isPaid = true
        shift1.notes = "Plantão tranquilo, cobertura do Dr. Marcos."
        
        // Present shift
        let shift2 = Shift(start: now, end: calendar.date(byAdding: .hour, value: 12, to: now)!, workplace: clinicaSaoJose)

        // Future shift
        let nextWeek = calendar.date(byAdding: .day, value: 7, to: now)!
        let shift3 = Shift(start: nextWeek, end: calendar.date(byAdding: .hour, value: 24, to: nextWeek)!, workplace: prontoSocorro)
        
        // No workplace information
        let nextMonth = calendar.date(byAdding: .month, value: 1, to: now)!
        let shift4 = Shift(start: nextMonth, end: calendar.date(byAdding: .hour, value: 24, to: nextWeek)!, workplace: nil)
        
        [shift1, shift2, shift3, shift4].forEach { context.insert($0) }
    }
}
