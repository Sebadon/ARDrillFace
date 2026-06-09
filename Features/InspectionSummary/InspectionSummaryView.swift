// InspectionSummaryView.swift
// ARDrillFace

import SwiftUI

struct InspectionSummaryView: View {

    let inspection: Inspection
    @Binding var path: NavigationPath

    var body: some View {
        List {
            // Encabezado de estado
            Section {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(inspection.faceCode.isEmpty ? "Sin código" : inspection.faceCode)
                            .font(.title2.bold())
                        Text("\(inspection.faenaName) · \(inspection.labor)")
                            .font(.subheadline).foregroundStyle(.secondary)
                        Text(inspection.createdAt.formatted(date: .long, time: .shortened))
                            .font(.caption).foregroundStyle(.tertiary)
                    }
                    Spacer()
                    VStack {
                        Image(systemName: statusIcon)
                            .font(.largeTitle)
                            .foregroundStyle(statusColor)
                        Text(inspection.status.displayName)
                            .font(.caption2.bold())
                            .foregroundStyle(statusColor)
                    }
                }
                .padding(.vertical, 4)
            }

            Section("Identificación") {
                LabeledContent("Nivel", value: inspection.level)
                LabeledContent("Labor", value: inspection.labor)
                LabeledContent("Responsable", value: inspection.responsibleName)
                LabeledContent("Sección nominal", value: inspection.nominalSection)
            }

            if let w = inspection.estimatedWidthM,
               let h = inspection.estimatedHeightM,
               let a = inspection.estimatedAreaM2 {
                Section("Geometría estimada") {
                    LabeledContent("Ancho", value: String(format: "%.2f m", w))
                    LabeledContent("Alto",  value: String(format: "%.2f m", h))
                    LabeledContent("Área",  value: String(format: "%.1f m²", a))
                }
            }

            if let patternName = inspection.patternName {
                Section("Plantilla utilizada") {
                    LabeledContent("Nombre", value: patternName)
                    if let v = inspection.patternVersion {
                        LabeledContent("Versión", value: v)
                    }
                    if let s = inspection.patternStatusAtUse {
                        LabeledContent("Estado al usar", value: s.displayName)
                    }
                }
            }

            if !inspection.calibrationAdjustments.isEmpty {
                Section("Ajustes de calibración (\(inspection.calibrationAdjustments.count))") {
                    ForEach(inspection.calibrationAdjustments) { adj in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(adj.parameter).font(.subheadline.bold())
                            Text("\(adj.previousValue) → \(adj.newValue)")
                                .font(.caption).foregroundStyle(.secondary)
                            Text(adj.timestamp.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption2).foregroundStyle(.tertiary)
                        }
                        .padding(.vertical, 2)
                    }
                }
            }

            if !inspection.warnings.isEmpty {
                Section("Advertencias (\(inspection.warnings.count))") {
                    ForEach(inspection.warnings) { w in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: warningIcon(w.severity))
                                .foregroundStyle(warningColor(w.severity))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(w.message).font(.subheadline)
                                Text(w.timestamp.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption2).foregroundStyle(.tertiary)
                            }
                        }
                        .padding(.vertical, 2)
                    }
                }
            }

            if !inspection.observations.isEmpty {
                Section("Observaciones") {
                    Text(inspection.observations)
                        .font(.subheadline).foregroundStyle(.secondary)
                }
            }

            // Acciones
            Section {
                ActionButton(icon: "arrow.up.doc.fill", title: "Exportar inspección", color: .blue) {
                    path.append(AppRoute.export(inspection))
                }
            }
        }
        .navigationTitle("Resumen de inspección")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Helpers

    private var statusIcon: String {
        switch inspection.status {
        case .created, .scanning, .calibrating: return "clock.fill"
        case .projected:  return "arkit"
        case .confirmed:  return "checkmark.seal.fill"
        case .exported:   return "square.and.arrow.up.fill"
        }
    }

    private var statusColor: Color {
        switch inspection.status {
        case .created, .scanning, .calibrating: return .blue
        case .projected:  return .orange
        case .confirmed:  return .green
        case .exported:   return .purple
        }
    }

    private func warningIcon(_ s: WarningSeverity) -> String {
        switch s {
        case .info:     return "info.circle.fill"
        case .caution:  return "exclamationmark.triangle.fill"
        case .critical: return "xmark.octagon.fill"
        }
    }

    private func warningColor(_ s: WarningSeverity) -> Color {
        switch s {
        case .info:     return .blue
        case .caution:  return .orange
        case .critical: return .red
        }
    }
}

private struct ActionButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 4)
        }
        .tint(color)
    }
}
