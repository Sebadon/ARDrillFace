// PatternLibraryView.swift
// ARDrillFace

import SwiftUI

struct PatternLibraryView: View {

    let inspection: Inspection
    @Binding var path: NavigationPath

    @Environment(AppEnvironment.self) private var appEnv
    @State private var patterns: [DrillPattern] = []
    @State private var isLoading = false
    @State private var selectedPatternId: String?
    @State private var showPreview: DrillPattern?

    var body: some View {
        List {
            if isLoading {
                HStack { Spacer(); ProgressView(); Spacer() }
            } else if patterns.isEmpty {
                emptyState
            } else {
                ForEach(patterns) { pattern in
                    PatternRow(
                        pattern: pattern,
                        isSelected: pattern.patternId == selectedPatternId
                    ) {
                        showPreview = pattern
                    }
                }
            }
        }
        .navigationTitle("Biblioteca de mallas")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $showPreview) { pattern in
            PatternPreviewView(pattern: pattern) {
                selectedPatternId = pattern.patternId
                showPreview = nil
                // En Iteración 5 se inyectará el patrón al contexto AR
            }
        }
        .task { await loadPatterns() }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "square.grid.3x3.fill")
                .font(.largeTitle).foregroundStyle(.quaternary)
            Text("No hay plantillas disponibles.\nImporte un archivo JSON para comenzar.")
                .font(.subheadline).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
    }

    private func loadPatterns() async {
        isLoading = true
        defer { isLoading = false }
        patterns = (try? await appEnv.patternRepository.fetchAll()) ?? []
    }
}

// MARK: - Fila de patrón

private struct PatternRow: View {
    let pattern: DrillPattern
    let isSelected: Bool
    let onPreview: () -> Void

    var body: some View {
        Button(action: onPreview) {
            HStack(spacing: 12) {
                Image(systemName: pattern.status.systemImage)
                    .foregroundStyle(pattern.status.color)
                    .font(.title3)
                    .frame(width: 30)
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(pattern.name).font(.headline).lineLimit(1)
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green).font(.caption)
                        }
                    }
                    Text("\(pattern.totalHoles) perforaciones · \(pattern.nominalWidthM, specifier: "%.1f") × \(pattern.nominalHeightM, specifier: "%.1f") m")
                        .font(.caption).foregroundStyle(.secondary)
                    HStack {
                        Text(pattern.status.displayName)
                            .font(.caption2.bold())
                            .padding(.horizontal, 6).padding(.vertical, 2)
                            .background(pattern.status.color.opacity(0.15))
                            .foregroundStyle(pattern.status.color)
                            .clipShape(Capsule())
                        Text("v\(pattern.version)")
                            .font(.caption2).foregroundStyle(.tertiary)
                    }
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.secondary).font(.caption)
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Vista previa del patrón

struct PatternPreviewView: View {

    let pattern: DrillPattern
    let onSelect: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    // Aviso si no es aprobado
                    if !pattern.isOperationallyValid {
                        WarningBanner(
                            icon: "exclamationmark.triangle.fill",
                            message: "Esta plantilla no está aprobada para uso operacional (\(pattern.status.displayName)). Debe ser revisada por el profesional responsable antes de usarla en terreno.",
                            severity: .critical
                        )
                    }

                    // Metadatos
                    GroupBox("Información") {
                        VStack(spacing: 0) {
                            MetaRow(label: "ID", value: pattern.patternId)
                            MetaRow(label: "Metodología", value: pattern.methodology)
                            MetaRow(label: "Versión", value: pattern.version)
                            MetaRow(label: "Estado", value: pattern.status.displayName)
                            if let approvedBy = pattern.approvedBy {
                                MetaRow(label: "Aprobado por", value: approvedBy)
                            }
                            MetaRow(label: "Sección nominal",
                                    value: "\(pattern.nominalWidthM, specifier: "%.1f") × \(pattern.nominalHeightM, specifier: "%.1f") m")
                            MetaRow(label: "Total perforaciones", value: "\(pattern.totalHoles)")
                        }
                    }

                    // Distribución por categoría
                    GroupBox("Distribución por categoría") {
                        ForEach(HoleCategory.allCases) { cat in
                            let count = pattern.holesByCategory[cat]?.count ?? 0
                            if count > 0 {
                                HStack {
                                    Circle().fill(cat.color).frame(width: 12, height: 12)
                                    Text(cat.displayName).font(.subheadline)
                                    Spacer()
                                    Text("\(count)").font(.subheadline.monospacedDigit())
                                        .foregroundStyle(.secondary)
                                }
                                .padding(.vertical, 2)
                            }
                        }
                    }

                    // Diagrama esquemático 2D
                    GroupBox("Vista previa esquemática") {
                        PatternSketchView(pattern: pattern)
                            .frame(height: 280)
                    }

                    // Botón de selección
                    Button(action: {
                        onSelect()
                        dismiss()
                    }) {
                        Label(
                            pattern.isOperationallyValid
                                ? "Seleccionar esta plantilla"
                                : "Seleccionar (no aprobada – requiere validación)",
                            systemImage: "checkmark.circle.fill"
                        )
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(pattern.isOperationallyValid ? Color.orange : Color.gray)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .padding(.bottom, 16)
                }
                .padding()
            }
            .navigationTitle(pattern.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Diagrama esquemático 2D del patrón

private struct PatternSketchView: View {
    let pattern: DrillPattern

    var body: some View {
        GeometryReader { geo in
            let W = pattern.nominalWidthM
            let H = pattern.nominalHeightM
            let padding = 16.0
            let scaleX = (geo.size.width  - padding * 2) / W
            let scaleY = (geo.size.height - padding * 2) / H
            let scale  = min(scaleX, scaleY)
            let offsetX = geo.size.width  / 2
            let offsetY = geo.size.height - padding

            Canvas { ctx, _ in
                // Fondo de sección
                let rect = CGRect(
                    x: offsetX - W / 2 * scale,
                    y: offsetY - H * scale,
                    width: W * scale,
                    height: H * scale
                )
                ctx.fill(Path(rect), with: .color(.gray.opacity(0.08)))
                ctx.stroke(Path(rect), with: .color(.gray.opacity(0.4)), lineWidth: 1)

                // Puntos de perforación
                for hole in pattern.holes {
                    let cx = offsetX + hole.localX * scale
                    let cy = offsetY - hole.localY * scale
                    let r: Double = 5
                    let ellipse = Path(ellipseIn: CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2))
                    ctx.fill(ellipse, with: .color(hole.category.color))
                }
            }
        }
    }
}

private struct MetaRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label).foregroundStyle(.secondary).font(.subheadline).frame(width: 120, alignment: .leading)
            Text(value).font(.subheadline)
            Spacer()
        }
        .padding(.vertical, 3)
        Divider()
    }
}
