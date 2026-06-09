// AppError.swift
// ARDrillFace
//
// Errores tipificados de la aplicación.

import Foundation

enum AppError: LocalizedError {
    // AR / LiDAR
    case lidarNotSupported
    case sceneReconstructionUnavailable
    case cameraPermissionDenied
    case trackingFailed(String)

    // Importación de patrones
    case invalidPatternJSON(String)
    case duplicatePatternID(String)
    case patternNotApproved(String)
    case holesOutsidePerimeter([String])

    // Persistencia
    case persistenceSaveFailed(String)
    case persistenceLoadFailed(String)

    // Exportación
    case exportFailed(String)

    // Geometría
    case insufficientPointCloud(Int)
    case planeFittingFailed
    case coordinateTransformFailed

    var errorDescription: String? {
        switch self {
        case .lidarNotSupported:
            return "Este dispositivo no tiene sensor LiDAR."
        case .sceneReconstructionUnavailable:
            return "La reconstrucción de escena no está disponible en este dispositivo."
        case .cameraPermissionDenied:
            return "Se requiere permiso de cámara para usar la realidad aumentada."
        case .trackingFailed(let detail):
            return "Error de seguimiento AR: \(detail)"
        case .invalidPatternJSON(let detail):
            return "El archivo JSON de la malla no es válido: \(detail)"
        case .duplicatePatternID(let id):
            return "Ya existe una plantilla con el identificador '\(id)'."
        case .patternNotApproved(let id):
            return "La plantilla '\(id)' no está aprobada para uso operacional."
        case .holesOutsidePerimeter(let ids):
            return "Collares fuera del perímetro: \(ids.joined(separator: ", "))"
        case .persistenceSaveFailed(let detail):
            return "No se pudo guardar la inspección: \(detail)"
        case .persistenceLoadFailed(let detail):
            return "No se pudo cargar los datos: \(detail)"
        case .exportFailed(let detail):
            return "Error al exportar: \(detail)"
        case .insufficientPointCloud(let count):
            return "Nube de puntos insuficiente (\(count) puntos). Aumente la cobertura."
        case .planeFittingFailed:
            return "No se pudo estimar el plano de la frente. Reintente el escaneo."
        case .coordinateTransformFailed:
            return "Error en la transformación de coordenadas."
        }
    }

    var recoverySuggestion: String? {
        switch self {
        case .lidarNotSupported, .sceneReconstructionUnavailable:
            return "Utilice un iPhone Pro o Pro Max compatible con LiDAR (iPhone 12 Pro o posterior)."
        case .cameraPermissionDenied:
            return "Vaya a Ajustes > ARDrillFace > Cámara y active el permiso."
        case .insufficientPointCloud:
            return "Realice un barrido más amplio y lento frente a la frente de trabajo."
        case .planeFittingFailed:
            return "Asegúrese de capturar la frente desde una distancia de 1 a 4 metros."
        default:
            return nil
        }
    }
}
