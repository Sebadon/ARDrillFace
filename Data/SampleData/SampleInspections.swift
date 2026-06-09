// SampleInspections.swift
// ARDrillFace
//
// ⚠️ DATOS FICTICIOS PARA DEMOSTRACIÓN
// Todas las inspecciones, nombres de faena y coordenadas son inventados.

import Foundation

enum SampleInspections {

    static var recentInspection: Inspection {
        var i = Inspection(
            faenaName:       "Faena Demo Norte (FICTICIA)",
            level:           "NV -320",
            labor:           "GA-12 Este",
            faceCode:        "FR-2024-042",
            responsibleName: "Operador Demo",
            observations:    "Datos de demostración. No operacional.",
            nominalSection:  "4.0 × 4.0 m",
            nominalWidthM:   4.0,
            nominalHeightM:  4.0
        )
        i.patternId      = "GAL-4X4-PAR-001-DEMO"
        i.patternName    = "Galería 4×4 – Corte paralelo (DEMO)"
        i.patternVersion = "1.0-DEMO"
        i.patternStatusAtUse = .approved
        i.estimatedWidthM  = 3.92
        i.estimatedHeightM = 3.87
        i.estimatedAreaM2  = 15.2
        i.status = .confirmed

        i.warnings.append(
            InspectionWarning(
                code:     "COVERAGE_LOW",
                message:  "Cobertura inferior al 90 % en sector corona.",
                severity: .caution
            )
        )
        i.calibrationAdjustments.append(
            CalibrationAdjustment(
                parameter:     "translationOffsetX",
                previousValue: "0.00 m",
                newValue:      "0.05 m",
                operatorName:  "Operador Demo"
            )
        )
        return i
    }

    static var allDemo: [Inspection] {
        var old = Inspection(
            faenaName:       "Faena Demo Sur (FICTICIA)",
            level:           "NV -280",
            labor:           "GA-07 Oeste",
            faceCode:        "FR-2024-039",
            responsibleName: "Operador Demo",
            observations:    "Segunda inspección de demostración.",
            nominalSection:  "4.0 × 4.0 m",
            nominalWidthM:   4.0,
            nominalHeightM:  4.0
        )
        old.status = .exported
        return [recentInspection, old]
    }
}
