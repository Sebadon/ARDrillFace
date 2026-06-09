// DrillPattern.swift
// ARDrillFace
//
// Plantilla de perforación importable desde JSON.
// Representa la malla teórica aprobada por el profesional responsable.
// La aplicación NO modifica silenciosamente una plantilla aprobada.

import Foundation

/// Plantilla de perforación para una labor específica.
///
/// Una plantilla en estado distinto de `.approved` no debe proyectarse
/// operacionalmente sin revisión previa del profesional responsable.
struct DrillPattern: Identifiable, Codable, Equatable {

    // MARK: - Identidad y trazabilidad

    /// Identificador único de la plantilla (ej. "GAL-4X4-PAR-001").
    let patternId: String

    /// Nombre descriptivo de la plantilla.
    var name: String

    /// Metodología o fuente técnica empleada en el diseño.
    var methodology: String

    /// Versión de la plantilla (ej. "1.0").
    var version: String

    /// Fecha de la versión actual (ISO 8601).
    var versionDate: String?

    /// Estado de aprobación.
    var status: PatternStatus

    /// Profesional que aprobó la versión (nombre o identificador).
    var approvedBy: String?

    // MARK: - Geometría nominal

    /// Ancho nominal de la sección en metros.
    var nominalWidthM: Double

    /// Altura nominal de la sección en metros.
    var nominalHeightM: Double

    /// Definición del origen de coordenadas locales.
    /// Opciones típicas: "floor_center", "face_center".
    var referenceOrigin: String

    // MARK: - Collares

    /// Lista de collares de perforación definidos en coordenadas locales.
    var holes: [DrillHole]

    // MARK: - Identificador para Identifiable

    var id: String { patternId }

    // MARK: - Propiedades calculadas

    var totalHoles: Int { holes.count }

    /// Collares agrupados por categoría.
    var holesByCategory: [HoleCategory: [DrillHole]] {
        Dictionary(grouping: holes, by: \.category)
    }

    /// Indica si la plantilla puede utilizarse operacionalmente.
    var isOperationallyValid: Bool {
        status.isOperationallyValid
    }

    // MARK: - Codable

    enum CodingKeys: String, CodingKey {
        case patternId
        case name
        case methodology
        case version
        case versionDate
        case status
        case approvedBy
        case nominalWidthM
        case nominalHeightM
        case referenceOrigin
        case holes
    }

    // MARK: - Equatable

    static func == (lhs: DrillPattern, rhs: DrillPattern) -> Bool {
        lhs.patternId == rhs.patternId && lhs.version == rhs.version
    }
}
