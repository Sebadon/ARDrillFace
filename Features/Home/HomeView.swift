// HomeView.swift
// ARDrillFace

import SwiftUI

struct HomeView: View {

    @Environment(AppEnvironment.self) private var appEnv
    @State private var viewModel: HomeViewModel?
    @Binding var path: NavigationPath

    var body: some View {
        Group {
            if let vm = viewModel {
                content(vm: vm)
            } else {
                ProgressView()
            }
        }
        .navigationTitle("ARDrillFace")
        .navigationBarTitleDisplayMode(.large)
        .toolbar { toolbarContent }
        .task {
            if viewModel == nil {
                let vm = HomeViewModel(inspectionRepository: appEnv.inspectionRepository)
                viewModel = vm
                await vm.loadInspections()
            }
        }
    }

    // MARK: - Contenido principal

    @ViewBuilder
    private func content(vm: HomeViewModel) -> some View {
        List {
            // Banner de compatibilidad LiDAR
            Section {
                LiDARStatusBanner(isSupported: vm.isLiDARSupported) {
                    path.append(AppRoute.lidarCompatibility)
                }
            }

            // Acciones principales
            Section("Acciones") {
                PrimaryActionRow(
                    icon: "plus.circle.fill",
                    color: .orange,
                    title: "Nueva inspección",
                    subtitle: "Crear registro de replanteo"
                ) {
                    path.append(AppRoute.newInspection)
                }

                PrimaryActionRow(
                    icon: "square.and.arrow.down.fill",
                    color: .blue,
                    title: "Importar plantilla JSON",
                    subtitle: "Cargar malla de perforación aprobada"
                ) {
                    // Iteración 4: se implementará el importador de archivos
                }
            }

            // Inspecciones recientes
            Section("Inspecciones recientes") {
                if vm.isLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                } else if vm.inspections.isEmpty {
                    EmptyStateRow(
                        icon: "doc.text.magnifyingglass",
                        message: "No hay inspecciones guardadas.\nCree una nueva inspección para comenzar."
                    )
                } else {
                    ForEach(vm.inspections) { inspection in
                        InspectionRow(inspection: inspection) {
                            path.append(AppRoute.inspectionSummary(inspection))
                        }
                    }
                    .onDelete { indexSet in
                        Task {
                            for index in indexSet {
                                await vm.delete(inspection: vm.inspections[index])
                            }
                        }
                    }
                }
            }
        }
        .alert("Error", isPresented: Binding(
            get: { vm.errorMessage != nil },
            set: { if !$0 { vm.errorMessage = nil } }
        )) {
            Button("OK") { vm.errorMessage = nil }
        } message: {
            Text(vm.errorMessage ?? "")
        }
    }

    // MARK: - Toolbar

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button {
                path.append(AppRoute.settings)
            } label: {
                Image(systemName: "gearshape.fill")
            }
        }
    }
}

// MARK: - Subcomponentes locales

private struct LiDARStatusBanner: View {
    let isSupported: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(systemName: isSupported ? "sensor.tag.radiowaves.forward.fill" : "exclamationmark.triangle.fill")
                    .font(.title2)
                    .foregroundStyle(isSupported ? Color.green : Color.orange)
                VStack(alignment: .leading, spacing: 2) {
                    Text(isSupported ? "LiDAR disponible" : "LiDAR no disponible")
                        .font(.headline)
                    Text(isSupported
                         ? "Dispositivo compatible con reconstrucción de escena."
                         : "Funcionalidad AR limitada en este dispositivo.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .buttonStyle(.plain)
    }
}

private struct PrimaryActionRow: View {
    let icon: String
    let color: Color
    let title: String
    let subtitle: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(color)
                    .frame(width: 32)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.headline)
                    Text(subtitle).font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
    }
}

private struct InspectionRow: View {
    let inspection: Inspection
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(inspection.faceCode.isEmpty ? "Sin código" : inspection.faceCode)
                        .font(.headline)
                    Text("\(inspection.faenaName) · \(inspection.labor)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(inspection.createdAt.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                Spacer()
                StatusBadge(status: inspection.status)
            }
            .padding(.vertical, 2)
        }
        .buttonStyle(.plain)
    }
}

private struct StatusBadge: View {
    let status: InspectionStatus

    var body: some View {
        Text(status.displayName)
            .font(.caption2.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(badgeColor.opacity(0.15))
            .foregroundStyle(badgeColor)
            .clipShape(Capsule())
    }

    private var badgeColor: Color {
        switch status {
        case .created, .scanning, .calibrating: return .blue
        case .projected: return .orange
        case .confirmed: return .green
        case .exported:  return .purple
        }
    }
}

private struct EmptyStateRow: View {
    let icon: String
    let message: String

    var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.largeTitle)
                    .foregroundStyle(.quaternary)
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.vertical, 24)
            Spacer()
        }
    }
}
