// NewInspectionView.swift
// ARDrillFace

import SwiftUI

struct NewInspectionView: View {

    @Environment(AppEnvironment.self) private var appEnv
    @Binding var path: NavigationPath
    @State private var viewModel: NewInspectionViewModel?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Group {
            if let vm = viewModel {
                form(vm: vm)
            } else {
                ProgressView()
            }
        }
        .navigationTitle("Nueva inspección")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            if viewModel == nil {
                viewModel = NewInspectionViewModel(
                    inspectionRepository: appEnv.inspectionRepository
                )
            }
        }
    }

    @ViewBuilder
    private func form(vm: NewInspectionViewModel) -> some View {
        Form {

            Section("Identificación de la labor") {
                LabeledField("Faena", placeholder: "Nombre de la faena", text: Binding(
                    get: { vm.faenaName }, set: { vm.faenaName = $0 }))
                LabeledField("Nivel", placeholder: "Ej. NV -320", text: Binding(
                    get: { vm.level }, set: { vm.level = $0 }))
                LabeledField("Labor", placeholder: "Ej. GA-12 Este", text: Binding(
                    get: { vm.labor }, set: { vm.labor = $0 }))
                LabeledField("Código de frente", placeholder: "Ej. FR-2024-042", text: Binding(
                    get: { vm.faceCode }, set: { vm.faceCode = $0 }))
            }

            Section("Responsable") {
                LabeledField("Nombre", placeholder: "Operador o supervisor responsable", text: Binding(
                    get: { vm.responsibleName }, set: { vm.responsibleName = $0 }))
            }

            Section("Sección nominal") {
                HStack {
                    Text("Ancho")
                    Spacer()
                    TextField("m", value: Binding(
                        get: { vm.nominalWidthM }, set: { vm.nominalWidthM = $0 }
                    ), format: .number)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 80)
                    Text("m").foregroundStyle(.secondary)
                }
                HStack {
                    Text("Alto")
                    Spacer()
                    TextField("m", value: Binding(
                        get: { vm.nominalHeightM }, set: { vm.nominalHeightM = $0 }
                    ), format: .number)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 80)
                    Text("m").foregroundStyle(.secondary)
                }
                HStack {
                    Text("Sección").foregroundStyle(.secondary)
                    Spacer()
                    Text(vm.nominalSection)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Observaciones") {
                TextEditor(text: Binding(
                    get: { vm.observations }, set: { vm.observations = $0 }
                ))
                .frame(minHeight: 80)
            }

            Section {
                Button {
                    Task {
                        await vm.createInspection()
                        if let inspection = vm.savedInspection {
                            path.append(AppRoute.scan(inspection))
                        }
                    }
                } label: {
                    HStack {
                        Spacer()
                        if vm.isSaving {
                            ProgressView().tint(.white)
                        } else {
                            Label("Crear inspección y escanear", systemImage: "sensor.tag.radiowaves.forward.fill")
                        }
                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .tint(.orange)
                .disabled(!vm.isFormValid || vm.isSaving)
            }
        }
        .alert("Error", isPresented: Binding(
            get: { vm.errorMessage != nil },
            set: { if !$0 { vm.errorMessage = nil } }
        )) {
            Button("OK") { vm.errorMessage = nil }
        } message: {
            Text(vm.errorMessage ?? "")
        }
    }
}

// MARK: - Campo con etiqueta

private struct LabeledField: View {
    let label: String
    let placeholder: String
    @Binding var text: String

    init(_ label: String, placeholder: String, text: Binding<String>) {
        self.label = label
        self.placeholder = placeholder
        self._text = text
    }

    var body: some View {
        HStack {
            Text(label).frame(width: 120, alignment: .leading)
            TextField(placeholder, text: $text)
                .autocorrectionDisabled()
        }
    }
}
