// PatternStatus.swift
// ARDrillFace
//
// Estado de aprobación de una plantilla de perforación.
// Una plantilla en estado distinto de "approved" no debe usarse
// operacionalmente sin revisión previa del profesional responsable.

import SwiftUI

/// Estado del ciclo de vida de una plantilla de perforación.
enum PatternStatus: String, Codable, CaseIterable, Identifiable {
    /// Borrador: en edición, no revisada.
    case draft    = "draft"
    /// Revisada por el responsable técnico, pendiente de aprobación formal.
    case reviewed = "reviewed"
    /// Aprobada y disponible para uso operacional.
    case approved = "approved"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .draft:    return "Borrador"
        case .reviewed: return "Revisada"
        case .approved: return "Aprobada"
        }
    }

    var color: Color {
        switch self {
        case .draft:    return .gray
        case .reviewed: return .orange
        case .approved: return .green
        }
    }

    var systemImage: String {
        switch self {
        case .draft:    return "pencil.circle"
        case .reviewed: return "eye.circle"
        case .approved: return "checkmark.seal.fill"
        }
    }

    /// Indica si la plantilla puede proyectarse en terreno.
    var isOperationallyValid: Bool {
        self == .approved
    }
}
