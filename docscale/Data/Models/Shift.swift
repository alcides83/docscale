//
//  Shift.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 18/01/26.
//

import SwiftUI
import SwiftData

@Model
final class Shift {
    var id: UUID = UUID()
    var dateStart: Date
    var dateEnd: Date
    var notes: String = ""
    var isPaid: Bool = false
    var netEarnings: Double
    
    // Relationship
    var workplace: Workplace? // Inverse relationship
    
    init(start: Date, end: Date, notes: String = "", workplace: Workplace?) {
        self.dateStart = start
        self.dateEnd = end
        self.notes = notes
        self.netEarnings = 100.0
        self.workplace = workplace
    }
}
