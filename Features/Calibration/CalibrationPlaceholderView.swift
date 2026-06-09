// CalibrationPlaceholderView.swift
// ARDrillFace
//
// Placeholder para el módulo de calibración manual.
// Se implementa completamente en la Iteración 6.

import SwiftUI

struct CalibrationPlaceholderView: View {
    let inspection: Inspection
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "ruler.fill")
                .font(.system(size: 72))
                .foregroundStyle(.blue)
            Text("Calibración de la frente")
                .font(.title2.bold())
            Text("Se implementa en la Iteración 6.\nPermitirá ajustar el origen, rotación y escala del sistema local de coordenadas.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button {
                path.append(AppRoute.patternLibrary(inspection))
            } label: {
                Label("Seleccionar plantilla", systemImage: "chevron.right.circle.fill")
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .navigationTitle("Calibración")
        .navigationBarTitleDisplayMode(.inline)
    }
}
