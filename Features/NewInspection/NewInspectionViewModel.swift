// NewInspectionViewModel.swift
// ARDrillFace

import Foundation

@MainActor
@Observable
final class NewInspectionViewModel {

    // MARK: - Campos del formulario

    var faenaName:       String = ""
    var level:           String = ""
    var labor:           String = ""
    var faceCode:        String = ""
    var responsibleName: String = ""
    var observations:    String = ""
    var nominalWidthM:   Double = 4.0
    var nominalHeightM:  Double = 4.0

    // MARK: - Estado

    var isSaving = false
    var errorMessage: String?
    var savedInspection: Inspection?

    // MARK: - Validación

    var isFormValid: Bool {
        !faenaName.isEmpty &&
        !level.isEmpty &&
        !labor.isEmpty &&
        !faceCode.isEmpty &&
        !responsibleName.isEmpty &&
        nominalWidthM > 0 &&
        nominalHeightM > 0
    }

    var nominalSection: String {
        String(format: "%.1f × %.1f m", nominalWidthM, nominalHeightM)
    }

    // MARK: - Dependencias

    private let inspectionRepository: any InspectionRepositoryProtocol

    init(inspectionRepository: any InspectionRepositoryProtocol) {
        self.inspectionRepository = inspectionRepository
    }

    // MARK: - Acciones

    func createInspection() async {
        guard isFormValid else { return }
        isSaving = true
        defer { isSaving = false }

        let inspection = Inspection(
            faenaName:       faenaName,
            level:           level,
            labor:           labor,
            faceCode:        faceCode,
            responsibleName: responsibleName,
            observations:    observations,
            nominalSection:  nominalSection,
            nominalWidthM:   nominalWidthM,
            nominalHeightM:  nominalHeightM
        )

        do {
            try await inspectionRepository.save(inspection)
            savedInspection = inspection
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
