// ScanPlaceholderView.swift
// ARDrillFace
//
// Placeholder para la vista de captura LiDAR.
// Se implementa completamente en la Iteración 2.

import SwiftUI

struct ScanPlaceholderView: View {
    let inspection: Inspection
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "sensor.tag.radiowaves.forward.fill")
                .font(.system(size: 72))
                .foregroundStyle(.orange)
            Text("Módulo de captura LiDAR")
                .font(.title2.bold())
            Text("Se implementa en la Iteración 2.\nEsta pantalla iniciará la sesión ARKit con reconstrucción de malla.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            // Acción provisional: ir directo a calibración con datos demo
            Button {
                path.append(AppRoute.calibration(inspection))
            } label: {
                Label("Continuar con datos demo", systemImage: "chevron.right.circle.fill")
                    .padding()
                    .background(Color.orange)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .navigationTitle("Escaneo LiDAR")
        .navigationBarTitleDisplayMode(.inline)
    }
}
