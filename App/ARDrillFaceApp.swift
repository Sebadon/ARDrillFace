// ARDrillFaceApp.swift
// ARDrillFace
//
// Punto de entrada principal de la aplicación.
// Requiere iOS 17.0+ y un dispositivo con sensor LiDAR para
// la funcionalidad completa de escaneo AR.

import SwiftUI

@main
struct ARDrillFaceApp: App {

    @State private var environment = AppEnvironment()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environment(environment)
        }
    }
}

// MARK: - Vista raíz con aviso de uso responsable

/// Vista raíz que muestra el aviso legal antes de permitir el acceso.
struct AppRootView: View {

    @State private var hasAcceptedDisclaimer = false

    var body: some View {
        if hasAcceptedDisclaimer {
            AppRouter()
        } else {
            DisclaimerView(onAccept: { hasAcceptedDisclaimer = true })
        }
    }
}

// MARK: - Aviso de uso responsable

struct DisclaimerView: View {

    let onAccept: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                // Encabezado
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.orange)
                    Text("ARDrillFace")
                        .font(.largeTitle.bold())
                }
                .padding(.top, 32)

                Text("Aviso de uso responsable")
                    .font(.title2.bold())

                Divider()

                // Cuerpo del aviso
                VStack(alignment: .leading, spacing: 14) {

                    DisclaimerSection(
                        icon: "wrench.and.screwdriver.fill",
                        title: "Herramienta de apoyo",
                        body: "Esta aplicación es una herramienta de apoyo para el replanteo digital de perforaciones. No sustituye la revisión, aprobación ni supervisión de un profesional competente en perforación y tronadura."
                    )

                    DisclaimerSection(
                        icon: "checkmark.seal.fill",
                        title: "Malla previamente aprobada",
                        body: "Solo utilice plantillas revisadas y aprobadas por el responsable técnico de la faena. La aplicación no calcula cargas explosivas, secuencias de iniciación ni parámetros de tronadura."
                    )

                    DisclaimerSection(
                        icon: "ruler.fill",
                        title: "Precisión instrumental",
                        body: "El sensor LiDAR del dispositivo móvil es una herramienta de apoyo portátil. En condiciones de baja iluminación, polvo o superficies irregulares, la precisión puede disminuir. Verifique siempre los resultados antes de confirmar el replanteo."
                    )

                    DisclaimerSection(
                        icon: "lock.shield.fill",
                        title: "Responsabilidad profesional",
                        body: "El uso de esta aplicación no releva al operador ni al profesional responsable de cumplir con la normativa, estándares de seguridad y procedimientos vigentes en la faena."
                    )
                }

                Spacer(minLength: 32)

                // Botón de aceptación
                Button(action: onAccept) {
                    Label("Entendido – Ingresar a la aplicación", systemImage: "checkmark.circle.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.bottom, 32)
            }
            .padding(.horizontal, 24)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct DisclaimerSection: View {
    let icon: String
    let title: String
    let body: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.orange)
                .frame(width: 30)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline)
                Text(body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
