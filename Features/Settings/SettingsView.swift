// SettingsView.swift
// ARDrillFace

import SwiftUI

struct SettingsView: View {

    @AppStorage("displayHoleLabels") private var displayHoleLabels = true
    @AppStorage("defaultZOffset")    private var defaultZOffset: Double = 0.005
    @AppStorage("operatorName")      private var operatorName = ""

    private let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    private let buildNumber = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"

    var body: some View {
        List {
            Section("Operador por defecto") {
                HStack {
                    Text("Nombre")
                    Spacer()
                    TextField("Nombre del operador", text: $operatorName)
                        .multilineTextAlignment(.trailing)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Visualización AR") {
                Toggle("Mostrar etiquetas de collares", isOn: $displayHoleLabels)
                HStack {
                    Text("Offset visual (m)")
                    Spacer()
                    Text(String(format: "%.3f", defaultZOffset))
                        .foregroundStyle(.secondary)
                }
                Slider(value: $defaultZOffset, in: 0.001...0.02, step: 0.001)
            }

            Section("Acerca de") {
                LabeledContent("Versión", value: "\(appVersion) (\(buildNumber))")
                LabeledContent("Plataforma", value: "iOS 17.0+")
                LabeledContent("Tecnologías", value: "ARKit · RealityKit · SwiftUI")
            }

            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Herramienta de apoyo", systemImage: "exclamationmark.triangle.fill")
                        .font(.headline).foregroundStyle(.orange)
                    Text("ARDrillFace es una herramienta de apoyo para el replanteo digital. No sustituye la validación profesional ni la aprobación de una malla operacional. Los resultados deben verificarse antes de iniciar la perforación.")
                        .font(.caption).foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            } header: {
                Text("Aviso legal")
            }
        }
        .navigationTitle("Configuración")
        .navigationBarTitleDisplayMode(.inline)
    }
}
