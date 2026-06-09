// InMemoryInspectionRepository.swift
// ARDrillFace
//
// Implementación en memoria del repositorio de inspecciones.
// Utilizada en Iteración 1 y en pruebas unitarias.
// La Iteración 7 reemplazará esto por una implementación SwiftData.

import Foundation

/// Repositorio en memoria para inspecciones.
/// Actor para garantizar acceso concurrente seguro.
actor InMemoryInspectionRepository: InspectionRepositoryProtocol {

    private var store: [UUID: Inspection] = [:]

    init(preloaded: [Inspection] = []) {
        for inspection in preloaded {
            store[inspection.id] = inspection
        }
    }

    func fetchAll() async throws -> [Inspection] {
        store.values.sorted { $0.createdAt > $1.createdAt }
    }

    func fetch(id: UUID) async throws -> Inspection? {
        store[id]
    }

    func save(_ inspection: Inspection) async throws {
        var updated = inspection
        updated.updatedAt = Date()
        store[inspection.id] = updated
    }

    func delete(id: UUID) async throws {
        store.removeValue(forKey: id)
    }
}
