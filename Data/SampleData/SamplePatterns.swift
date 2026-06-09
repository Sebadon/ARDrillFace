// SamplePatterns.swift
// ARDrillFace
//
// ⚠️ DATOS FICTICIOS ÚNICAMENTE PARA DEMOSTRACIÓN
// Las coordenadas, categorías y dimensiones de esta plantilla
// NO representan una malla operacional real ni han sido aprobadas
// por ningún profesional competente. NO utilizar en terreno.

import Foundation

enum SamplePatterns {

    /// Plantilla ficticia de demostración: galería 4 x 4 m, corte paralelo.
    /// Representa la estructura mínima requerida por la aplicación.
    static let gallery4x4Parallel: DrillPattern = {
        let holes: [DrillHole] = [

            // --- Corte central (cut) ---
            // Cuatro perforaciones formando el arranque inicial
            DrillHole(id: "C-01", category: .cut,     localX: -0.25, localY: 1.85),
            DrillHole(id: "C-02", category: .cut,     localX:  0.25, localY: 1.85),
            DrillHole(id: "C-03", category: .cut,     localX: -0.25, localY: 2.35),
            DrillHole(id: "C-04", category: .cut,     localX:  0.25, localY: 2.35),

            // --- Alivio (relief) ---
            DrillHole(id: "R-01", category: .relief,  localX: -0.70, localY: 1.60),
            DrillHole(id: "R-02", category: .relief,  localX:  0.70, localY: 1.60),
            DrillHole(id: "R-03", category: .relief,  localX: -0.70, localY: 2.60),
            DrillHole(id: "R-04", category: .relief,  localX:  0.70, localY: 2.60),

            // --- Destroza (stoping) ---
            DrillHole(id: "S-01", category: .stoping, localX: -1.30, localY: 1.10),
            DrillHole(id: "S-02", category: .stoping, localX:  1.30, localY: 1.10),
            DrillHole(id: "S-03", category: .stoping, localX: -1.30, localY: 2.10),
            DrillHole(id: "S-04", category: .stoping, localX:  1.30, localY: 2.10),
            DrillHole(id: "S-05", category: .stoping, localX: -1.30, localY: 3.10),
            DrillHole(id: "S-06", category: .stoping, localX:  1.30, localY: 3.10),

            // --- Contorno: hastiales ---
            DrillHole(id: "K-01", category: .contour, localX: -1.85, localY: 0.60),
            DrillHole(id: "K-02", category: .contour, localX:  1.85, localY: 0.60),
            DrillHole(id: "K-03", category: .contour, localX: -1.85, localY: 1.60),
            DrillHole(id: "K-04", category: .contour, localX:  1.85, localY: 1.60),
            DrillHole(id: "K-05", category: .contour, localX: -1.85, localY: 2.60),
            DrillHole(id: "K-06", category: .contour, localX:  1.85, localY: 2.60),

            // --- Contorno: corona ---
            DrillHole(id: "K-07", category: .contour, localX: -1.30, localY: 3.70),
            DrillHole(id: "K-08", category: .contour, localX: -0.65, localY: 3.85),
            DrillHole(id: "K-09", category: .contour, localX:  0.00, localY: 3.90),
            DrillHole(id: "K-10", category: .contour, localX:  0.65, localY: 3.85),
            DrillHole(id: "K-11", category: .contour, localX:  1.30, localY: 3.70),

            // --- Piso ---
            DrillHole(id: "F-01", category: .floor,   localX: -1.20, localY: 0.20),
            DrillHole(id: "F-02", category: .floor,   localX: -0.40, localY: 0.20),
            DrillHole(id: "F-03", category: .floor,   localX:  0.40, localY: 0.20),
            DrillHole(id: "F-04", category: .floor,   localX:  1.20, localY: 0.20),

            // --- Control geométrico ---
            DrillHole(id: "G-01", category: .control, localX: -1.90, localY: 0.10,
                      notes: "Punto de control: hastial izquierdo – piso"),
            DrillHole(id: "G-02", category: .control, localX:  1.90, localY: 0.10,
                      notes: "Punto de control: hastial derecho – piso"),
        ]

        return DrillPattern(
            patternId:       "GAL-4X4-PAR-001-DEMO",
            name:            "Galería 4×4 – Corte paralelo (DEMO)",
            methodology:     "Plantilla ficticia de demostración. No operacional.",
            version:         "1.0-DEMO",
            versionDate:     "2024-01-01",
            status:          .approved,
            approvedBy:      "Sistema – datos ficticios",
            nominalWidthM:   4.0,
            nominalHeightM:  4.0,
            referenceOrigin: "floor_center",
            holes:           holes
        )
    }()

    /// Plantilla mínima de demostración para pruebas de importación JSON.
    static let minimumDemo: DrillPattern = DrillPattern(
        patternId:       "MIN-DEMO-001",
        name:            "Mínimo demo (DEMO)",
        methodology:     "Datos ficticios para pruebas unitarias",
        version:         "0.1-DEMO",
        versionDate:     nil,
        status:          .draft,
        approvedBy:      nil,
        nominalWidthM:   3.0,
        nominalHeightM:  3.0,
        referenceOrigin: "floor_center",
        holes: [
            DrillHole(id: "D-01", category: .cut,  localX: 0.0, localY: 1.5),
            DrillHole(id: "D-02", category: .floor, localX: 0.0, localY: 0.2),
        ]
    )

    /// Todos los patrones de demostración disponibles.
    static let all: [DrillPattern] = [gallery4x4Parallel, minimumDemo]
}

// MARK: - Extensión de inicializador conveniente para demo

private extension DrillHole {
    init(
        id: String,
        category: HoleCategory,
        localX: Double,
        localY: Double,
        depthM: Double? = nil,
        notes: String? = nil
    ) {
        self.init(
            id: id,
            category: category,
            localX: localX,
            localY: localY,
            diameterMm: nil,
            depthM: depthM,
            azimuthDeg: nil,
            inclinationDeg: nil,
            notes: notes
        )
    }
}
