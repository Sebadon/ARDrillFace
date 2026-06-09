// ExportPlaceholderView.swift
// ARDrillFace
//
// Placeholder para la exportación de resultados.
// Se implementa completamente en la Iteración 7.

import SwiftUI

struct ExportPlaceholderView: View {
    let inspection: Inspection

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "square.and.arrow.up.fill")
                .font(.system(size: 72))
                .foregroundStyle(.green)
            Text("Exportación")
                .font(.title2.bold())
            Text("Se implementa en la Iteración 7.\nGenerará archivos JSON, CSV, imagen PNG y resumen de la inspección.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .navigationTitle("Exportar")
        .navigationBarTitleDisplayMode(.inline)
    }
}
