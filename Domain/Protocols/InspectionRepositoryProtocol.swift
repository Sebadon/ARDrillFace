// InspectionRepositoryProtocol.swift
// ARDrillFace
//
// Contrato de persistencia para inspecciones.
// La implementación concreta puede ser SwiftData, Core Data o memoria.

import Foundation

/// Protocolo de repositorio de inspecciones.
/// Los ViewModels interactúan solo con este protocolo.
protocol InspectionRepositoryProtocol: AnyObject {
    /// Retorna todas las inspecciones ordenadas por fecha descendente.
    func fetchAll() async throws -> [Inspection]

    /// Busca una inspección por ID.
    func fetch(id: UUID) async throws -> Inspection?

    /// Persiste o actualiza una inspección.
    func save(_ inspection: Inspection) async throws

    /// Elimina una inspección.
    func delete(id: UUID) async throws
}
