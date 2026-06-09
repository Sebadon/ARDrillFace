// HomeViewModel.swift
// ARDrillFace

import Foundation
import ARKit

@MainActor
@Observable
final class HomeViewModel {

    // MARK: - Estado

    var inspections: [Inspection] = []
    var isLoading = false
    var errorMessage: String?

    // MARK: - LiDAR

    let isLiDARSupported: Bool = ARWorldTrackingConfiguration
        .supportsSceneReconstruction(.meshWithClassification)

    // MARK: - Dependencias

    private let inspectionRepository: any InspectionRepositoryProtocol

    init(inspectionRepository: any InspectionRepositoryProtocol) {
        self.inspectionRepository = inspectionRepository
    }

    // MARK: - Acciones

    func loadInspections() async {
        isLoading = true
        defer { isLoading = false }
        do {
            inspections = try await inspectionRepository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func delete(inspection: Inspection) async {
        do {
            try await inspectionRepository.delete(id: inspection.id)
            inspections.removeAll { $0.id == inspection.id }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
