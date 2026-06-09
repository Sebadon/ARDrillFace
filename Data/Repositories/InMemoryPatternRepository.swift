// InMemoryPatternRepository.swift
// ARDrillFace
//
// Implementación en memoria del repositorio de plantillas.
// Cargada con los datos de demostración de SamplePatterns.

import Foundation

actor InMemoryPatternRepository: PatternRepositoryProtocol {

    private var store: [String: DrillPattern] = [:]

    init(preloaded: [DrillPattern] = SamplePatterns.all) {
        for pattern in preloaded {
            store[pattern.patternId] = pattern
        }
    }

    func fetchAll() async throws -> [DrillPattern] {
        store.values.sorted { $0.name < $1.name }
    }

    func fetch(patternId: String) async throws -> DrillPattern? {
        store[patternId]
    }

    func save(_ pattern: DrillPattern) async throws {
        store[pattern.patternId] = pattern
    }

    func importFromJSON(_ data: Data) async throws -> DrillPattern {
        let decoder = JSONDecoder()
        let pattern: DrillPattern
        do {
            pattern = try decoder.decode(DrillPattern.self, from: data)
        } catch {
            throw AppError.invalidPatternJSON(error.localizedDescription)
        }

        // Validaciones
        guard !pattern.patternId.isEmpty else {
            throw AppError.invalidPatternJSON("El campo 'patternId' es obligatorio.")
        }
        guard !pattern.holes.isEmpty else {
            throw AppError.invalidPatternJSON("La plantilla no contiene perforaciones.")
        }
        guard pattern.nominalWidthM > 0, pattern.nominalHeightM > 0 else {
            throw AppError.invalidPatternJSON("Las dimensiones nominales deben ser positivas.")
        }

        // Verificar IDs únicos de collares
        let holeIDs = pattern.holes.map(\.id)
        let uniqueIDs = Set(holeIDs)
        if holeIDs.count != uniqueIDs.count {
            throw AppError.invalidPatternJSON("Existen collares con ID duplicado en la plantilla.")
        }

        // Verificar si ya existe una plantilla con ese ID
        if store[pattern.patternId] != nil {
            throw AppError.duplicatePatternID(pattern.patternId)
        }

        store[pattern.patternId] = pattern
        return pattern
    }

    func delete(patternId: String) async throws {
        store.removeValue(forKey: patternId)
    }
}
