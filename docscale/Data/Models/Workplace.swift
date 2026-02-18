//
//  Workplace.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 18/01/26.
//

import SwiftUI
import SwiftData

@Model
final class Workplace {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#007AFF"
    
    // Relationship
    @Relationship(deleteRule: .cascade, inverse: \Shift.workplace)
    var shifts: [Shift] = [] // 1 to N relationship
    
    init(name: String, colorHex: String) {
        self.name = name
        self.colorHex = colorHex
    }
}
