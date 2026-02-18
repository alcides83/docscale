#  App structure

Plantaozinho/
├── App/
│   ├── PlantaozinhoApp.swift       // Entry Point (@main, configura o ModelContainer)
│   ├── MainTabView.swift           // A TabBar que gerencia a navegação principal
│   └── AppState.swift              // (Opcional) Gerenciamento de estado global simples
│
├── Data/                           // Camada de Dados (SwiftData)
│   ├── Models/
│   │   ├── Shift.swift             // A classe @Model do Plantão
│   │   ├── Shift+Calculation.swift // A extension com a lógica de cálculo (Motor)
│   │   ├── Workplace.swift         // A classe @Model do Local
│   │   └── ShiftTemplate.swift     // A classe @Model dos Favoritos
│   └── Mocks/
│       └── PreviewContainer.swift  // Dados falsos para o Canvas do Xcode funcionar
│
├── Core/                           // Utilitários e Extensões Globais
│   ├── Extensions/
│   │   ├── Color+Palette.swift     // Sua paleta de cores (shiftPalette)
│   │   ├── Date+Extensions.swift   // Formatadores de data
│   │   └── View+Extensions.swift   // Modificadores de UI comuns
│   └── Constants/
│       └── AppIcons.swift          // Nomes dos SF Symbols
│
├── Services/                       // Integrações com o Mundo Externo
│   ├── CalendarManager.swift       // Lógica do EventKit (Apple Calendar)
│   ├── NotificationManager.swift   // Lógica de UserNotifications
│   ├── WidgetManager.swift         // Helper para recarregar timelines
│   └── PDFExporter.swift           // Lógica de geração de relatórios
│
├── Features/                       // As Telas do App (O "Recheio")
│   ├── Onboarding/
│   │   ├── OnboardingView.swift
│   │   └── Components/
│   │       └── OnboardingPage.swift
│   │
│   ├── Dashboard/ (Home)
│   │   ├── HomeView.swift
│   │   └── Components/
│   │       ├── NextShiftCard.swift
│   │       ├── FinancialOverviewGrid.swift
│   │       └── ShiftRowView.swift
│   │
│   ├── Agenda/ (Calendário)
│   │   ├── CalendarScreen.swift    // A tela completa
│   │   ├── Components/
│   │   │   ├── CalendarViewWrapper.swift // O UIViewRepresentable do UICalendarView
│   │   │   └── ShiftDetailRow.swift      // A linha detalhada da lista
│   │
│   ├── ShiftManagement/ (Adicionar/Editar)
│   │   ├── AddEditShiftView.swift
│   │   └── Components/
│   │       ├── WorkplaceSelectionCapsule.swift
│   │       └── ShiftCalculationBreakdown.swift // O card de memória de cálculo
│   │
│   ├── WorkplaceSettings/ (Gestão de Locais)
│   │   ├── WorkplacesListView.swift
│   │   └── AddWorkplaceView.swift
│   │
│   └── Financials/ (Estatísticas)
│       └── FinancialStatsView.swift
│
└── Resources/
    ├── Assets.xcassets             // Imagens e Cores
    ├── Info.plist                  // Permissões (Calendário, Notificações)
    └── Localizable.strings         // Textos (se for traduzir futuro)
