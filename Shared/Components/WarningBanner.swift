// WarningBanner.swift
// ARDrillFace
//
// Banner de advertencia reutilizable en vistas AR y de biblioteca.

import SwiftUI

/// Severidad del banner de advertencia.
enum BannerSeverity {
    case info, caution, critical

    var color: Color {
        switch self {
        case .info:     return .blue
        case .caution:  return .orange
        case .critical: return .red
        }
    }
}

/// Banner de advertencia visible con ícono, mensaje y color codificado.
struct WarningBanner: View {
    let icon: String
    let message: String
    let severity: BannerSeverity

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(severity.color)
                .font(.title3)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(severity.color)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(severity.color.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
