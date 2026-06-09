// HoleCategory.swift
// ARDrillFace
//
// Categorías de perforación reconocidas por la aplicación.
// No incluye lógica de carga ni secuenciación.

import SwiftUI

/// Clasificación funcional de cada perforación en la malla de avance.
enum HoleCategory: String, Codable, CaseIterable, Identifiable {
    /// Perforaciones de corte: generan la cavidad inicial de expansión.
    case cut        = "cut"
    /// Perforaciones de alivio o auxiliary: rodean el corte y amplían la cavidad.
    case relief     = "relief"
    /// Perforaciones de destroza: fragmentan la masa principal de roca.
    case stoping    = "stoping"
    /// Perforaciones de contorno: definen el perfil final de la excavación.
    case contour    = "contour"
    /// Perforaciones de piso: controlan el nivel del solado.
    case floor      = "floor"
    /// Puntos de control geométrico: utilizados para verificar la proyección.
    case control    = "control"
    /// Categoría no clasificada o definida por la faena.
    case other      = "other"

    var id: String { rawValue }

    /// Nombre legible para mostrar en la interfaz.
    var displayName: String {
        switch self {
        case .cut:     return "Corte"
        case .relief:  return "Alivio"
        case .stoping: return "Destroza"
        case .contour: return "Contorno"
        case .floor:   return "Piso"
        case .control: return "Control"
        case .other:   return "Otro"
        }
    }

    /// Color diferenciador en la visualización AR.
    /// Paleta de alto contraste para condiciones de baja iluminación.
    var color: Color {
        switch self {
        case .cut:     return Color(red: 1.0, green: 0.2, blue: 0.2)   // rojo
        case .relief:  return Color(red: 1.0, green: 0.6, blue: 0.0)   // naranja
        case .stoping: return Color(red: 1.0, green: 1.0, blue: 0.0)   // amarillo
        case .contour: return Color(red: 0.2, green: 0.8, blue: 1.0)   // cyan
        case .floor:   return Color(red: 0.4, green: 0.9, blue: 0.4)   // verde
        case .control: return Color(red: 0.8, green: 0.4, blue: 1.0)   // violeta
        case .other:   return Color(red: 0.7, green: 0.7, blue: 0.7)   // gris
        }
    }

    /// Símbolo SF para la interfaz.
    var systemImage: String {
        switch self {
        case .cut:     return "circle.fill"
        case .relief:  return "circle.dashed"
        case .stoping: return "diamond.fill"
        case .contour: return "square.on.circle"
        case .floor:   return "arrow.down.to.line"
        case .control: return "scope"
        case .other:   return "questionmark.circle"
        }
    }
}
