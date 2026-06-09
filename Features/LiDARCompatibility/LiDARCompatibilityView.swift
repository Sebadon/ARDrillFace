// LiDARCompatibilityView.swift
// ARDrillFace
//
// Muestra el estado detallado de compatibilidad de hardware.

import SwiftUI
import ARKit

struct LiDARCompatibilityView: View {

    private let lidarSupported = ARWorldTrackingConfiguration
        .supportsSceneReconstruction(.meshWithClassification)
    private let worldTracking = ARWorldTrackingConfiguration.isSupported
    private let depthData     = ARWorldTrackingConfiguration
        .supportsFrameSemantics(.sceneDepth)

    var body: some View {
        List {
            Section("Sensor LiDAR") {
                CapabilityRow(
                    title: "Reconstrucción de escena",
                    detail: "Requerida para escanear la frente",
                    supported: lidarSupported
                )
                CapabilityRow(
                    title: "Datos de profundidad (sceneDepth)",
                    detail: "Opcional – mejora la densidad del mapa",
                    supported: depthData
                )
            }

            Section("ARKit") {
                CapabilityRow(
                    title: "World Tracking",
                    detail: "Posicionamiento en 6 grados de libertad",
                    supported: worldTracking
                )
            }

            Section {
                if lidarSupported {
                    HStack {
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                        Text("Este dispositivo es compatible con ARDrillFace.")
                            .font(.subheadline)
                    }
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.orange)
                            Text("Funcionalidad limitada").font(.headline)
                        }
                        Text("La captura LiDAR requiere un iPhone 12 Pro o posterior con sensor LiDAR. En este dispositivo solo estarán disponibles las vistas de demostración con datos ficticios.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Compatibilidad LiDAR")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct CapabilityRow: View {
    let title: String
    let detail: String
    let supported: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: supported ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundStyle(supported ? .green : .red)
                .font(.title3)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}
