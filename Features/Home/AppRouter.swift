// AppRouter.swift
// ARDrillFace
//
// Enrutador principal de la aplicación basado en NavigationStack.
// Centraliza todas las rutas de navegación para facilitar el mantenimiento.

import SwiftUI

/// Destinos de navegación de la aplicación.
enum AppRoute: Hashable {
    case newInspection
    case lidarCompatibility
    case scan(Inspection)
    case calibration(Inspection)
    case patternLibrary(Inspection)
    case arProjection(Inspection)
    case inspectionSummary(Inspection)
    case export(Inspection)
    case settings

    func hash(into hasher: inout Hasher) {
        switch self {
        case .newInspection:         hasher.combine("newInspection")
        case .lidarCompatibility:    hasher.combine("lidarCompatibility")
        case .scan(let i):           hasher.combine("scan"); hasher.combine(i.id)
        case .calibration(let i):    hasher.combine("calibration"); hasher.combine(i.id)
        case .patternLibrary(let i): hasher.combine("patternLibrary"); hasher.combine(i.id)
        case .arProjection(let i):   hasher.combine("arProjection"); hasher.combine(i.id)
        case .inspectionSummary(let i): hasher.combine("summary"); hasher.combine(i.id)
        case .export(let i):         hasher.combine("export"); hasher.combine(i.id)
        case .settings:              hasher.combine("settings")
        }
    }

    static func == (lhs: AppRoute, rhs: AppRoute) -> Bool {
        lhs.hashValue == rhs.hashValue
    }
}

/// Vista raíz de navegación.
struct AppRouter: View {

    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(path: $path)
                .navigationDestination(for: AppRoute.self) { route in
                    destination(for: route)
                }
        }
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .newInspection:
            NewInspectionView(path: $path)
        case .lidarCompatibility:
            LiDARCompatibilityView()
        case .scan(let inspection):
            ScanPlaceholderView(inspection: inspection, path: $path)
        case .calibration(let inspection):
            CalibrationPlaceholderView(inspection: inspection, path: $path)
        case .patternLibrary(let inspection):
            PatternLibraryView(inspection: inspection, path: $path)
        case .arProjection(let inspection):
            ARProjectionPlaceholderView(inspection: inspection)
        case .inspectionSummary(let inspection):
            InspectionSummaryView(inspection: inspection, path: $path)
        case .export(let inspection):
            ExportPlaceholderView(inspection: inspection)
        case .settings:
            SettingsView()
        }
    }
}
