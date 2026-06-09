// Inspection.swift
// ARDrillFace
//
// Registro principal de una sesión de replanteo.
// Incluye metadatos de la labor, referencia a la plantilla utilizada
// y el historial de ajustes aplicados en terreno.

import Foundation
import simd

/// Registro completo de una inspección de replanteo.
struct Inspection: Identifiable, Codable {

    // MARK: - Identidad

    let id: UUID
    var createdAt: Date
    var updatedAt: Date

    // MARK: - Metadatos de la labor

    var faenaName: String
    var level: String
    var labor: String
    var faceCode: String
    var responsibleName: String
    var observations: String

    /// Sección nominal (ej. "4.0 x 4.0 m").
    var nominalSection: String
    var nominalWidthM: Double
    var nominalHeightM: Double

    // MARK: - Plantilla utilizada

    /// Identificador de la plantilla seleccionada.
    var patternId: String?

    /// Nombre de la plantilla (capturado al momento de la inspección para trazabilidad).
    var patternName: String?

    /// Versión de la plantilla utilizada.
    var patternVersion: String?

    /// Estado de la plantilla en el momento de la inspección.
    var patternStatusAtUse: PatternStatus?

    // MARK: - Resultado geométrico

    /// Ancho estimado de la frente en metros (calculado por el procesador geométrico).
    var estimatedWidthM: Double?

    /// Altura estimada de la frente en metros.
    var estimatedHeightM: Double?

    /// Área estimada de la sección en m².
    var estimatedAreaM2: Double?

    // MARK: - Historial de ajustes manuales

    var calibrationAdjustments: [CalibrationAdjustment]

    // MARK: - Advertencias registradas

    var warnings: [InspectionWarning]

    // MARK: - Estado de la inspección

    var status: InspectionStatus

    // MARK: - Inicializador

    init(
        faenaName: String = "",
        level: String = "",
        labor: String = "",
        faceCode: String = "",
        responsibleName: String = "",
        observations: String = "",
        nominalSection: String = "",
        nominalWidthM: Double = 0,
        nominalHeightM: Double = 0
    ) {
        self.id = UUID()
        self.createdAt = Date()
        self.updatedAt = Date()
        self.faenaName = faenaName
        self.level = level
        self.labor = labor
        self.faceCode = faceCode
        self.responsibleName = responsibleName
        self.observations = observations
        self.nominalSection = nominalSection
        self.nominalWidthM = nominalWidthM
        self.nominalHeightM = nominalHeightM
        self.calibrationAdjustments = []
        self.warnings = []
        self.status = .created
    }
}

// MARK: - Tipos relacionados

/// Estado del ciclo de vida de una inspección.
enum InspectionStatus: String, Codable {
    case created    = "created"
    case scanning   = "scanning"
    case calibrating = "calibrating"
    case projected  = "projected"
    case confirmed  = "confirmed"
    case exported   = "exported"

    var displayName: String {
        switch self {
        case .created:     return "Creada"
        case .scanning:    return "Escaneando"
        case .calibrating: return "Calibrando"
        case .projected:   return "Proyectada"
        case .confirmed:   return "Confirmada"
        case .exported:    return "Exportada"
        }
    }
}

/// Registro de un ajuste manual realizado durante la calibración.
struct CalibrationAdjustment: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let parameter: String
    let previousValue: String
    let newValue: String
    let operatorName: String

    init(parameter: String, previousValue: String, newValue: String, operatorName: String) {
        self.id = UUID()
        self.timestamp = Date()
        self.parameter = parameter
        self.previousValue = previousValue
        self.newValue = newValue
        self.operatorName = operatorName
    }
}

/// Advertencia registrada durante la inspección.
struct InspectionWarning: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let code: String
    let message: String
    let severity: WarningSeverity

    init(code: String, message: String, severity: WarningSeverity) {
        self.id = UUID()
        self.timestamp = Date()
        self.code = code
        self.message = message
        self.severity = severity
    }
}

/// Nivel de severidad de una advertencia.
enum WarningSeverity: String, Codable {
    case info     = "info"
    case caution  = "caution"
    case critical = "critical"
}
