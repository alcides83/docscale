//
//  AddEditSwiftView.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 06/02/26.
//

import SwiftUI
import SwiftData

struct AddEditSwiftView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    // Search for avaliable workplaces
    @Query(sort: \Workplace.name) var workplaces: [Workplace]
    
    // Editing object (null for new Shift)
    let shiftToEdit: Shift?
    
    // --- FORM STATE ---
    // Do not modify original object until saving
    @State private var selectedWorkplace: Workplace?
    @State private var dateStart: Date = Date()
    @State private var dateEnd: Date = Date().addingTimeInterval(60*60)
    @State private var notes: String = ""
    
    // Dynamic title
    var isEditing: Bool { shiftToEdit != nil }
    
    var body: some View {
        NavigationStack {
            Form {
                // --- Section #1 (Where) ---
                Section(header: Text("Local de Trabalho")) {
                    if workplaces.isEmpty {
                        ContentUnavailableView("Nenhum local", systemImage: "building.2", description: Text("Cadastre um local de trabalho primeiro."))
                    } else {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(workplaces) { wp in
                                    WorkplaceSelectionCapsule(workplace: wp, isSelected: selectedWorkplace == wp )
                                        .onTapGesture {
                                            withAnimation(.snappy) {
                                                selectedWorkplace = wp
                                            }
                                        }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                //.listRowBackground(Color.clear)
                //.listRowInsets(EdgeInsets()) // Remove default margins
                
                // --- Section #2 (When) ---
                Section {
                    //  UX : hide datepicker after selection (#2DO)
                    DatePicker("Início", selection: $dateStart, displayedComponents: [.date, .hourAndMinute])
                        .onChange(of: dateStart) { oldValue, newValue in
                            // UX: if is not editing, keep 12h diff between start and end dates
                            if !isEditing && newValue > dateEnd {
                                dateEnd = newValue.addingTimeInterval(12 * 3600)
                            }
                        }
                    DatePicker("Fim", selection: $dateEnd, displayedComponents: [.date, .hourAndMinute])
                } header: {
                    Text("Horário")
                } footer: {
                    // Show shift duration
                    let duration = dateEnd.timeIntervalSince(dateStart) / 3600
                    if duration > 0 {
                        Text("Duração: \(String(format: "%.1f", duration)) horas")
                    }
                }
                // --- Section #3 (Extra) ---
                TextField("Notas", text: $notes, axis:.vertical)
                    .lineLimit(2...4)
            }
            .navigationTitle(isEditing ? "Editar Plantão" : "Novo Plantão")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(isEditing ? "Atualizar" : "Salvar") { saveAction() }
                    // Disabled if no workplace selected or invalid dates
                        .disabled(selectedWorkplace == nil || dateEnd <= dateStart)
                        //.disabled(dateEnd <= dateStart)
                }
            }
            // --- Load data when opening (edit mode) ---
            .onAppear {
                if let shift = shiftToEdit {
                    // Populate states with existing object data
                    selectedWorkplace = shift.workplace
                    dateStart = shift.dateStart
                    dateEnd = shift.dateEnd
                    notes = shift.notes
                } else if let firstWp = workplaces.first {
                    // Creation mode: select first workplace by default
                    selectedWorkplace = firstWp
                }
            }
        }
    }
    
    // MARK: - Save logic
    private func saveAction() {
        guard let workplace = selectedWorkplace else { return }
        
        if let existingShift = shiftToEdit {
            // Edit mode
            existingShift.dateStart = dateStart
            existingShift.dateEnd = dateEnd
            existingShift.workplace = workplace // If workplace changed
            existingShift.notes = notes
        } else {
            // Creation mode
            let newShift = Shift(start: dateStart, end: dateEnd, notes: notes, workplace: workplace)
            modelContext.insert(newShift)
        }
        dismiss()
    }
    
    // MARK: Visual component for workplace selection (pill)
    struct WorkplaceSelectionCapsule: View {
        let workplace: Workplace
        let isSelected: Bool
        
        var color: Color { Color(hex: workplace.colorHex) }
        
        var body: some View {
            HStack {
                Image(systemName: "building.2.fill")
                Text(workplace.name)
                    .fontWeight(.medium)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
            .background(isSelected ? color : color.opacity(0.1))
            .foregroundColor(isSelected ? .white : color )
            .clipShape(Capsule())
            .overlay (
                Capsule()
                .stroke(isSelected ? color : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview("Add Shift") {
    AddEditSwiftView(shiftToEdit: nil)
        .modelContainer(PreviewContainer.container)
}

#Preview("Edit Shift") {
    let now = Date()
    let calendar = Calendar.current
    let santaLuzia = Workplace(name: "Hosp. Santa Luzia", colorHex: "#007AFF")
    let lastWeek = calendar.date(byAdding: .day, value: -7, to: now)!
    let shift = Shift(start: lastWeek, end: calendar.date(byAdding: .hour, value: 12, to: lastWeek)!, notes: "Plantão tranquilo, cobertura do Dr. Marcos.", workplace: santaLuzia)
    AddEditSwiftView(shiftToEdit: shift)
        .modelContainer(PreviewContainer.container)
}
