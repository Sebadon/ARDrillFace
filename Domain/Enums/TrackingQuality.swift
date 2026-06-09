// TrackingQuality.swift
// ARDrillFace
//
// Estado de calidad del posicionamiento AR.
// El sistema debe bloquear la confirmación de proyección cuando
// el estado sea "poor" o "lost".

import SwiftUI

/// Calidad del seguimiento espacial en tiempo real.
enum TrackingQuality: Equatable {
    case good
    case limited(reason: String)
    case poor(reason: String)
    case lost

    // MARK: - Propiedades de presentación

    var displayName: String {
        switch self {
        case .good:             return "Captura estable"
        case .limited:          return "Tracking limitado"
        case .poor:             return "Tracking insuficiente"
        case .lost:             return "Tracking perdido"
        }
    }

    var userMessage: String {
        switch self {
        case .good:
            return "Captura estable."
        case .limited(let reason):
            return reason.isEmpty ? "Mueva el dispositivo lentamente." : reason
        case .poor(let reason):
            return reason.isEmpty
                ? "Tracking insuficiente: recalibre."
                : reason
        case .lost:
            return "Tracking perdido. Vuelva a la posición inicial."
        }
    }

    var color: Color {
        switch self {
        case .good:    return .green
        case .limited: return .yellow
        case .poor:    return .orange
        case .lost:    return .red
        }
    }

    var systemImage: String {
        switch self {
        case .good:    return "checkmark.circle.fill"
        case .limited: return "exclamationmark.triangle.fill"
        case .poor:    return "xmark.octagon.fill"
        case .lost:    return "location.slash.fill"
        }
    }

    /// Bloquea la confirmación de proyección cuando es crítico.
    var blocksConfirmation: Bool {
        switch self {
        case .good, .limited: return false
        case .poor, .lost:    return true
        }
    }
}
