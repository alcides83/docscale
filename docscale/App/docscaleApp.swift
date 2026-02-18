//
//  docscaleApp.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 18/01/26.
//

import SwiftUI
import SwiftData

@main
struct docscaleApp: App {
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema ([
            Shift.self,
            Workplace.self
        ])
        
        let modelConfiguration = ModelConfiguration (
            schema: schema,
            isStoredInMemoryOnly: true,
        )
        
        do {
            return try ModelContainer (for: schema, configurations: modelConfiguration)
        } catch {
            fatalError("Could not create ModelContainer: \(error.localizedDescription)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(sharedModelContainer)
    }
}
