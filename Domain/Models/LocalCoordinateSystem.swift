// LocalCoordinateSystem.swift
// ARDrillFace
//
// Sistema de coordenadas local de la frente de trabajo.
// Define la terna ortonormal (X, Y, Z) anclada a la frente:
//   X: horizontal (positivo hacia la derecha mirando la frente)
//   Y: vertical (positivo hacia arriba)
//   Z: normal a la frente (positivo hacia el observador)

import Foundation
import simd
import Accelerate

/// Sistema de referencia local calibrado para una frente de avance.
///
/// Todos los collares de la plantilla se expresan primero en este sistema
/// y luego se transforman al sistema mundial de ARKit mediante la
/// matriz `worldTransform`.
struct LocalCoordinateSystem: Codable {

    // MARK: - Origen

    /// Origen del sistema local en coordenadas mundiales de ARKit.
    /// Normalmente corresponde al centro del piso de la frente.
    var origin: SIMD3<Float>

    // MARK: - Ejes unitarios (en coordenadas mundiales)

    /// Eje X local: horizontal, apuntando a la derecha de la frente.
    var axisX: SIMD3<Float>

    /// Eje Y local: vertical, apuntando hacia arriba.
    var axisY: SIMD3<Float>

    /// Eje Z local: normal a la frente, apuntando hacia el observador.
    var axisZ: SIMD3<Float>

    // MARK: - Ajustes de calibración

    /// Rotación adicional aplicada manualmente alrededor de Z (grados).
    var rotationOffsetDeg: Float = 0

    /// Traslación adicional aplicada manualmente en el plano XY local (metros).
    var translationOffsetX: Float = 0
    var translationOffsetY: Float = 0

    // MARK: - Inicializador por defecto (plano XY horizontal)

    static var identity: LocalCoordinateSystem {
        LocalCoordinateSystem(
            origin: .zero,
            axisX: SIMD3(1, 0, 0),
            axisY: SIMD3(0, 1, 0),
            axisZ: SIMD3(0, 0, 1)
        )
    }

    // MARK: - Transformación local → mundial

    /// Convierte un punto en coordenadas locales 2D (x, y en la frente) a
    /// coordenadas mundiales 3D de ARKit.
    ///
    /// - Parameters:
    ///   - localX: Coordenada horizontal local en metros.
    ///   - localY: Coordenada vertical local en metros.
    ///   - zOffset: Separación visual respecto a la superficie (evita z-fighting).
    /// - Returns: Posición en el espacio mundial de ARKit.
    func worldPosition(localX: Float, localY: Float, zOffset: Float = 0.005) -> SIMD3<Float> {
        // Aplicar offset de calibración manual
        let adjustedX = localX + translationOffsetX
        let adjustedY = localY + translationOffsetY

        // Aplicar rotación adicional alrededor de Z
        let angleRad = rotationOffsetDeg * (.pi / 180.0)
        let rotX = adjustedX * cos(angleRad) - adjustedY * sin(angleRad)
        let rotY = adjustedX * sin(angleRad) + adjustedY * cos(angleRad)

        // Componer en coordenadas mundiales
        return origin
            + axisX * rotX
            + axisY * rotY
            + axisZ * zOffset
    }

    // MARK: - Codable (SIMD no es Codable por defecto; usar arrays)

    enum CodingKeys: String, CodingKey {
        case origin, axisX, axisY, axisZ
        case rotationOffsetDeg, translationOffsetX, translationOffsetY
    }

    init(
        origin: SIMD3<Float>,
        axisX: SIMD3<Float>,
        axisY: SIMD3<Float>,
        axisZ: SIMD3<Float>,
        rotationOffsetDeg: Float = 0,
        translationOffsetX: Float = 0,
        translationOffsetY: Float = 0
    ) {
        self.origin = origin
        self.axisX = axisX
        self.axisY = axisY
        self.axisZ = axisZ
        self.rotationOffsetDeg = rotationOffsetDeg
        self.translationOffsetX = translationOffsetX
        self.translationOffsetY = translationOffsetY
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let o = try c.decode([Float].self, forKey: .origin)
        let x = try c.decode([Float].self, forKey: .axisX)
        let y = try c.decode([Float].self, forKey: .axisY)
        let z = try c.decode([Float].self, forKey: .axisZ)
        origin = SIMD3(o[0], o[1], o[2])
        axisX  = SIMD3(x[0], x[1], x[2])
        axisY  = SIMD3(y[0], y[1], y[2])
        axisZ  = SIMD3(z[0], z[1], z[2])
        rotationOffsetDeg  = try c.decodeIfPresent(Float.self, forKey: .rotationOffsetDeg)  ?? 0
        translationOffsetX = try c.decodeIfPresent(Float.self, forKey: .translationOffsetX) ?? 0
        translationOffsetY = try c.decodeIfPresent(Float.self, forKey: .translationOffsetY) ?? 0
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode([origin.x, origin.y, origin.z], forKey: .origin)
        try c.encode([axisX.x, axisX.y, axisX.z],   forKey: .axisX)
        try c.encode([axisY.x, axisY.y, axisY.z],   forKey: .axisY)
        try c.encode([axisZ.x, axisZ.y, axisZ.z],   forKey: .axisZ)
        try c.encode(rotationOffsetDeg,  forKey: .rotationOffsetDeg)
        try c.encode(translationOffsetX, forKey: .translationOffsetX)
        try c.encode(translationOffsetY, forKey: .translationOffsetY)
    }
}
