// LocalCoordinateSystemTests.swift
// ARDrillFaceTests

import XCTest
import simd
@testable import ARDrillFace

final class LocalCoordinateSystemTests: XCTestCase {

    // Sistema de referencia canónico: XY horizontal, Z saliente
    private var canonicalSystem: LocalCoordinateSystem {
        LocalCoordinateSystem(
            origin: SIMD3(0, 0, 0),
            axisX:  SIMD3(1, 0, 0),
            axisY:  SIMD3(0, 1, 0),
            axisZ:  SIMD3(0, 0, 1)
        )
    }

    func test_worldPosition_origin_isZeroOffset() {
        let sys = canonicalSystem
        let pos = sys.worldPosition(localX: 0, localY: 0, zOffset: 0)
        XCTAssertEqual(pos.x, 0, accuracy: 1e-5)
        XCTAssertEqual(pos.y, 0, accuracy: 1e-5)
        XCTAssertEqual(pos.z, 0, accuracy: 1e-5)
    }

    func test_worldPosition_rightAxis() {
        let sys = canonicalSystem
        let pos = sys.worldPosition(localX: 1.0, localY: 0, zOffset: 0)
        XCTAssertEqual(pos.x, 1.0, accuracy: 1e-5)
        XCTAssertEqual(pos.y, 0,   accuracy: 1e-5)
        XCTAssertEqual(pos.z, 0,   accuracy: 1e-5)
    }

    func test_worldPosition_upAxis() {
        let sys = canonicalSystem
        let pos = sys.worldPosition(localX: 0, localY: 2.0, zOffset: 0)
        XCTAssertEqual(pos.x, 0,   accuracy: 1e-5)
        XCTAssertEqual(pos.y, 2.0, accuracy: 1e-5)
        XCTAssertEqual(pos.z, 0,   accuracy: 1e-5)
    }

    func test_worldPosition_zOffset_appliedAlongNormal() {
        let sys = canonicalSystem
        let offset: Float = 0.005
        let pos = sys.worldPosition(localX: 0, localY: 0, zOffset: offset)
        XCTAssertEqual(pos.z, offset, accuracy: 1e-5)
    }

    func test_worldPosition_withTranslationOffset() {
        var sys = canonicalSystem
        sys.translationOffsetX = 0.1
        let pos = sys.worldPosition(localX: 0, localY: 0, zOffset: 0)
        XCTAssertEqual(pos.x, 0.1, accuracy: 1e-5)
    }

    func test_worldPosition_withRotationOffset_90degrees() {
        var sys = canonicalSystem
        sys.rotationOffsetDeg = 90
        // Punto (1, 0) rotado 90° debe dar (0, 1)
        let pos = sys.worldPosition(localX: 1.0, localY: 0, zOffset: 0)
        XCTAssertEqual(pos.x, 0.0, accuracy: 1e-4)
        XCTAssertEqual(pos.y, 1.0, accuracy: 1e-4)
    }

    func test_localCoordinateSystem_codingRoundtrip() throws {
        let sys = canonicalSystem
        let data    = try JSONEncoder().encode(sys)
        let decoded = try JSONDecoder().decode(LocalCoordinateSystem.self, from: data)
        XCTAssertEqual(decoded.origin.x, sys.origin.x, accuracy: 1e-6)
        XCTAssertEqual(decoded.axisX.x,  sys.axisX.x,  accuracy: 1e-6)
    }

    func test_worldPosition_withNonzeroOrigin() {
        var sys = canonicalSystem
        sys.origin = SIMD3(1, 2, 3)
        let pos = sys.worldPosition(localX: 0, localY: 0, zOffset: 0)
        XCTAssertEqual(pos.x, 1.0, accuracy: 1e-5)
        XCTAssertEqual(pos.y, 2.0, accuracy: 1e-5)
        XCTAssertEqual(pos.z, 3.0, accuracy: 1e-5)
    }
}
