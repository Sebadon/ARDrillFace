// ARProjectionPlaceholderView.swift
// ARDrillFace
//
// Placeholder para la proyección AR de collares.
// Se implementa completamente en la Iteración 5.

import SwiftUI

struct ARProjectionPlaceholderView: View {
    let inspection: Inspection

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "arkit")
                .font(.system(size: 72))
                .foregroundStyle(.purple)
            Text("Proyección AR")
                .font(.title2.bold())
            Text("Se implementa en la Iteración 5.\nMostrará los collares de perforación superpuestos en realidad aumentada sobre la frente.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .navigationTitle("Proyección AR")
        .navigationBarTitleDisplayMode(.inline)
    }
}
