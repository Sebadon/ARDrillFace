// PatternRepositoryProtocol.swift
// ARDrillFace
//
// Contrato de repositorio para plantillas de perforación.

import Foundation

/// Protocolo de repositorio de plantillas de perforación.
protocol PatternRepositoryProtocol: AnyObject {
    /// Retorna todas las plantillas disponibles.
    func fetchAll() async throws -> [DrillPattern]

    /// Busca una plantilla por su identificador único.
    func fetch(patternId: String) async throws -> DrillPattern?

    /// Persiste o actualiza una plantilla.
    /// - Throws: `AppError.duplicatePatternID` si ya existe un ID diferente.
    func save(_ pattern: DrillPattern) async throws

    /// Importa una plantilla desde datos JSON.
    /// Valida estructura, categorías, coordenadas y estado de aprobación.
    func importFromJSON(_ data: Data) async throws -> DrillPattern

    /// Elimina una plantilla por ID.
    func delete(patternId: String) async throws
}
