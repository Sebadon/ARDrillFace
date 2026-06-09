// AppEnvironment.swift
// ARDrillFace
//
// Contenedor de dependencias compartidas inyectado como EnvironmentObject.
// Todos los repositorios y servicios se crean aquí para facilitar
// la sustitución en pruebas.

import SwiftUI
import ARKit

@MainActor
@Observable
final class AppEnvironment {

    // MARK: - Repositorios

    let inspectionRepository: any InspectionRepositoryProtocol
    let patternRepository: any PatternRepositoryProtocol

    // MARK: - Compatibilidad LiDAR

    /// Indica si el dispositivo soporta reconstrucción de escena con LiDAR.
    let isLiDARSupported: Bool

    /// Indica si el dispositivo soporta tracking de mundo completo.
    let isWorldTrackingSupported: Bool

    // MARK: - Estado global de la aplicación

    var currentInspection: Inspection?
    var selectedPattern: DrillPattern?

    // MARK: - Inicializador

    init(
        inspectionRepository: any InspectionRepositoryProtocol = InMemoryInspectionRepository(
            preloaded: SampleInspections.allDemo
        ),
        patternRepository: any PatternRepositoryProtocol = InMemoryPatternRepository()
    ) {
        self.inspectionRepository = inspectionRepository
        self.patternRepository    = patternRepository

        // Verificación de hardware en tiempo de ejecución
        self.isLiDARSupported = ARWorldTrackingConfiguration
            .supportsSceneReconstruction(.meshWithClassification)
        self.isWorldTrackingSupported = ARWorldTrackingConfiguration.isSupported
    }
}
