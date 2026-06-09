// DrillPatternTests.swift
// ARDrillFaceTests
//
// Pruebas unitarias de modelos y repositorios de dominio.

import XCTest
@testable import ARDrillFace

final class DrillPatternTests: XCTestCase {

    // MARK: - Pruebas de modelo DrillHole

    func test_drillHole_encodingRoundtrip() throws {
        let hole = DrillHole(
            id: "H-001",
            category: .cut,
            localX: -0.25,
            localY: 1.85,
            diameterMm: 45,
            depthM: 3.5,
            azimuthDeg: nil,
            inclinationDeg: nil,
            notes: "Test"
        )

        let encoder = JSONEncoder()
        let decoder = JSONDecoder()
        let data    = try encoder.encode(hole)
        let decoded = try decoder.decode(DrillHole.self, from: data)

        XCTAssertEqual(decoded.id,       hole.id)
        XCTAssertEqual(decoded.category, hole.category)
        XCTAssertEqual(decoded.localX,   hole.localX,  accuracy: 1e-6)
        XCTAssertEqual(decoded.localY,   hole.localY,  accuracy: 1e-6)
        XCTAssertEqual(decoded.depthM,   hole.depthM)
        XCTAssertEqual(decoded.notes,    hole.notes)
    }

    func test_drillHole_categoryEquality() {
        let a = DrillHole(id: "A", category: .cut,   localX: 0, localY: 0)
        let b = DrillHole(id: "A", category: .floor, localX: 1, localY: 1)
        XCTAssertEqual(a, b, "La igualdad se basa solo en el id")
    }

    // MARK: - Pruebas de modelo DrillPattern

    func test_drillPattern_holeCounting() {
        let pattern = SamplePatterns.gallery4x4Parallel
        XCTAssertEqual(pattern.totalHoles, 31)
    }

    func test_drillPattern_holesByCategory_containsCut() {
        let pattern = SamplePatterns.gallery4x4Parallel
        let cuts = pattern.holesByCategory[.cut] ?? []
        XCTAssertEqual(cuts.count, 4)
    }

    func test_drillPattern_isOperationallyValid_whenApproved() {
        let pattern = SamplePatterns.gallery4x4Parallel
        XCTAssertTrue(pattern.isOperationallyValid)
    }

    func test_drillPattern_isNotOperationallyValid_whenDraft() {
        let pattern = SamplePatterns.minimumDemo
        XCTAssertFalse(pattern.isOperationallyValid)
    }

    func test_drillPattern_jsonRoundtrip() throws {
        let original = SamplePatterns.gallery4x4Parallel
        let encoder  = JSONEncoder()
        let decoder  = JSONDecoder()
        let data     = try encoder.encode(original)
        let decoded  = try decoder.decode(DrillPattern.self, from: data)

        XCTAssertEqual(decoded.patternId,    original.patternId)
        XCTAssertEqual(decoded.version,      original.version)
        XCTAssertEqual(decoded.holes.count,  original.holes.count)
    }

    func test_drillPattern_importFromValidJSON() async throws {
        let repo = InMemoryPatternRepository(preloaded: [])
        let jsonURL = Bundle(for: type(of: self))
            .url(forResource: "SamplePattern", withExtension: "json")

        // Si el bundle no tiene el recurso (test sin bundle completo), usar codificación directa
        let data: Data
        if let url = jsonURL {
            data = try Data(contentsOf: url)
        } else {
            data = try JSONEncoder().encode(SamplePatterns.minimumDemo)
        }
        let imported = try await repo.importFromJSON(data)
        XCTAssertFalse(imported.patternId.isEmpty)
    }

    // MARK: - Pruebas de repositorio

    func test_inMemoryInspectionRepository_saveAndFetch() async throws {
        let repo = InMemoryInspectionRepository()
        var inspection = Inspection(faenaName: "Test", level: "L1",
                                    labor: "LA", faceCode: "F1",
                                    responsibleName: "Op1", observations: "",
                                    nominalSection: "4x4", nominalWidthM: 4, nominalHeightM: 4)
        inspection.status = .confirmed

        try await repo.save(inspection)
        let fetched = try await repo.fetch(id: inspection.id)
        XCTAssertNotNil(fetched)
        XCTAssertEqual(fetched?.status, .confirmed)
    }

    func test_inMemoryInspectionRepository_delete() async throws {
        let repo = InMemoryInspectionRepository()
        let inspection = Inspection(faenaName: "X", level: "L", labor: "L",
                                    faceCode: "F", responsibleName: "R",
                                    observations: "", nominalSection: "",
                                    nominalWidthM: 0, nominalHeightM: 0)
        try await repo.save(inspection)
        try await repo.delete(id: inspection.id)
        let fetched = try await repo.fetch(id: inspection.id)
        XCTAssertNil(fetched)
    }

    func test_inMemoryPatternRepository_fetchAll_returnsSampleData() async throws {
        let repo = InMemoryPatternRepository()
        let all  = try await repo.fetchAll()
        XCTAssertFalse(all.isEmpty)
    }

    func test_inMemoryPatternRepository_duplicateID_throws() async throws {
        let repo = InMemoryPatternRepository()
        let pattern = SamplePatterns.gallery4x4Parallel
        let data = try JSONEncoder().encode(pattern)

        do {
            _ = try await repo.importFromJSON(data)
            XCTFail("Debería lanzar AppError.duplicatePatternID")
        } catch AppError.duplicatePatternID {
            // esperado
        }
    }

    // MARK: - Pruebas de PatternStatus

    func test_patternStatus_approved_isOperationallyValid() {
        XCTAssertTrue(PatternStatus.approved.isOperationallyValid)
    }

    func test_patternStatus_draft_isNotOperationallyValid() {
        XCTAssertFalse(PatternStatus.draft.isOperationallyValid)
    }

    // MARK: - Pruebas de HoleCategory

    func test_holeCategory_allCasesHaveDisplayName() {
        for cat in HoleCategory.allCases {
            XCTAssertFalse(cat.displayName.isEmpty, "Categoría \(cat.rawValue) sin nombre")
        }
    }

    func test_holeCategory_decodingFromRawValue() throws {
        let json = #"{"id":"X","category":"contour","xM":0,"yM":0}"#.data(using: .utf8)!
        let hole = try JSONDecoder().decode(DrillHole.self, from: json)
        XCTAssertEqual(hole.category, .contour)
    }
}
