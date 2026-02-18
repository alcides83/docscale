//
//  ContentView.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 18/01/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    
    // Search for avaliable shifts
    @Query(sort: \Shift.dateStart, order: .forward) // se colocar .reverse o nextshift nao funciona.
    private var allShifts: [Shift]
    
    // Logic for finding next shift
    private var nextShift: Shift? {
        // Take the first shift that hasn't finished yet
        allShifts.first { $0.dateEnd > Date.now }
    }
    
    // Logic for future list (excluding the nextShift)
    private var upcomingShifts: [Shift] {
        allShifts
            .filter { $0.dateStart > Date.now }
            .dropFirst() // Already represented on nextShift var
            .prefix(5) // Show only the next 5 shifts
            .map { $0 }
    }
    
    // Edit shift state
    @State private var shiftToEdit: Shift?
    @State private var showAddSheet = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                // 1. Header
                HeaderView()
                
                // 2. Next shift (Hero Card)
                if let shift = nextShift {
                    NextShiftCard(shift: shift)
                    //.shadow(color: .black.opacity(0.1), radius: 10, y: 5)
                }
                
                // 3. Financial summary
                FinancialOverviewGrid(shifts: allShifts)
                
                // 4. Quick list (next few days)
                VStack(alignment: .leading, spacing: 16) {
                    Text("Próximos dias")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    ForEach(upcomingShifts) { shift in
                        ShiftRowView(shift: shift)
                        Divider()
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showAddSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddEditSwiftView(shiftToEdit: nil)
            }
            /*
             List {
             ForEach(allShifts) { shift in
             HStack {
             VStack(alignment: .leading) {
             Text(shift.workplace?.name ?? "Sem local")
             .font(.headline)
             Text(shift.dateStart.formatted(date: .abbreviated, time: .shortened))
             .font(.subheadline)
             Spacer()
             Text(Int.random(in: 800..<1200), format: .currency(code: "BRL"))
             .foregroundColor(.green)
             }
             }
             // Swipe actions
             .swipeActions(edge: .trailing, allowsFullSwipe: false) {
             // Delete button (red)
             Button(role: .destructive) {
             deleteShift(shift)
             }
             
             // Edit button
             Button {
             shiftToEdit = shift
             } label: {
             Label("Editar", systemImage: "pencil")
             }
             .tint(.blue) // Edit button color
             }
             }
             }
             .navigationTitle("Plantões")
             .toolbar {
             ToolbarItem(placement: .primaryAction) {
             Button(action: { showAddSheet = true }) {
             Image(systemName: "plus")
             }
             }
             }
             // Sheet to add a new shift
             .sheet(isPresented: $showAddSheet) {
             AddEditSwiftView(shiftToEdit: nil)
             }
             // Sheet to edit an existing shift
             .sheet(item: $shiftToEdit) { shift in
             AddEditSwiftView(shiftToEdit: shift)
             }
             .overlay {
             if allShifts.isEmpty {
             ContentUnavailableView(
             "Nenhum Plantão",
             systemImage: "building.2",
             description: Text("Adicione um plantão para começar.")
             )
             }
             }
             */
        }
    }
    
    private func deleteShift(_ shift: Shift) {
        modelContext.delete(shift)
    }
}

#Preview {
    HomeView()
        .modelContainer(PreviewContainer.container)
}
