// DrillHole.swift
// ARDrillFace
//
// Modelo de un collar de perforación en coordenadas locales 2D
// de la frente (sistema XY local) y, una vez transformado, en
// coordenadas globales 3D del mundo AR.

import Foundation
import simd

/// Representa un punto de collar de perforación importado desde una plantilla.
///
/// Las coordenadas `localX` y `localY` están expresadas en metros
/// respecto al origen local de la frente (normalmente centro del piso).
/// Las coordenadas `worldPosition` se calculan en tiempo de ejecución
/// por `DrillPatternTransformer`.
struct DrillHole: Identifiable, Codable, Equatable {

    // MARK: - Identidad

    /// Identificador único dentro de la plantilla (ej. "H-001").
    let id: String

    /// Categoría funcional de la perforación.
    var category: HoleCategory

    // MARK: - Coordenadas locales (sistema 2D de la frente)

    /// Posición horizontal en metros desde el origen local (positivo = derecha).
    var localX: Double

    /// Posición vertical en metros desde el origen local (positivo = arriba).
    var localY: Double

    // MARK: - Parámetros teóricos opcionales

    /// Diámetro de perforación en milímetros (nil si no está definido en la plantilla).
    var diameterMm: Double?

    /// Profundidad teórica en metros (nil si no está definido).
    var depthM: Double?

    /// Azimut teórico en grados desde el norte local (nil si la perforación es perpendicular).
    var azimuthDeg: Double?

    /// Inclinación teórica respecto a la horizontal, en grados (nil = perpendicular a la frente).
    var inclinationDeg: Double?

    /// Notas u observaciones asociadas a este collar.
    var notes: String?

    // MARK: - Estado en terreno (calculado en tiempo de ejecución, no persistido en JSON)

    /// Posición 3D en el sistema de coordenadas mundial de ARKit.
    /// Se calcula mediante `DrillPatternTransformer` y no forma parte del JSON de importación.
    var worldPosition: SIMD3<Float>?

    /// Indica si el collar está fuera del perímetro detectado de la frente.
    var isOutsidePerimeter: Bool = false

    /// Indica si el collar está seleccionado en la interfaz.
    var isSelected: Bool = false

    // MARK: - Codable (excluye propiedades de tiempo de ejecución)

    enum CodingKeys: String, CodingKey {
        case id
        case category
        case localX       = "xM"
        case localY       = "yM"
        case diameterMm
        case depthM
        case azimuthDeg
        case inclinationDeg
        case notes
    }

    // MARK: - Equatable

    static func == (lhs: DrillHole, rhs: DrillHole) -> Bool {
        lhs.id == rhs.id
    }
}
