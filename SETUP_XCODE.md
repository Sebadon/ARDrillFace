# ARDrillFace — Instrucciones de configuración en Xcode

## Requisitos

| Componente | Versión mínima |
|------------|----------------|
| Xcode | 15.2 o superior |
| iOS Deployment Target | **17.0** |
| Dispositivo físico | iPhone 12 Pro / 13 Pro / 14 Pro / 15 Pro / Pro Max / 16 Pro |
| macOS (host de desarrollo) | Sonoma 14.0+ |

> El simulador de iOS **no soporta LiDAR**. La funcionalidad de escaneo requiere dispositivo físico.
> Las vistas de demostración (Iteración 1) sí funcionan en simulador.

---

## Pasos de configuración

### 1. Crear el proyecto Xcode

1. Abra Xcode → **File > New > Project**
2. Seleccione **iOS > App**
3. Configure:
   - **Product Name:** `ARDrillFace`
   - **Team:** su Apple Developer account (gratuita o paga)
   - **Bundle Identifier:** `com.yourname.ARDrillFace`
   - **Interface:** SwiftUI
   - **Language:** Swift
   - **Storage:** None (la persistencia se agrega en Iteración 7)
4. Haga clic en **Create** y elija la carpeta donde ya existe el código fuente

### 2. Reemplazar los archivos generados por Xcode

Xcode habrá creado `ContentView.swift` y `ARDrillFaceApp.swift` por defecto.
Elimínelos y agregue todos los archivos de la carpeta `ARDrillFace/`:

1. En Xcode, seleccione el grupo `ARDrillFace` en el Project Navigator
2. Haga clic derecho → **Add Files to "ARDrillFace"...**
3. Seleccione la carpeta `ARDrillFace/` completa
4. Active **"Create groups"** y **"Add to target: ARDrillFace"**
5. Haga clic en **Add**

La estructura de grupos debe quedar:
```
ARDrillFace/
├── App/
├── Domain/
│   ├── Models/
│   ├── Enums/
│   ├── Protocols/
│   └── UseCases/
├── Data/
│   ├── Repositories/
│   └── SampleData/
├── Features/
│   ├── Home/
│   ├── NewInspection/
│   ├── LiDARCompatibility/
│   ├── Scan/
│   ├── Calibration/
│   ├── PatternSelection/
│   ├── ARProjection/
│   ├── InspectionSummary/
│   └── Settings/
├── Shared/
│   └── Components/
└── Tests/
    └── DomainTests/
```

### 3. Crear el target de pruebas

1. File > New > Target > **iOS Unit Testing Bundle**
2. Nombre: `ARDrillFaceTests`
3. Agregue los archivos de `Tests/DomainTests/` a este target
4. Asegúrese de que el módulo principal `ARDrillFace` esté en **Target Membership** de los tests

### 4. Configurar Info.plist

Agregue las siguientes claves en el `Info.plist` del target principal:

```xml
<key>NSCameraUsageDescription</key>
<string>ARDrillFace utiliza la cámara para la captura LiDAR y la proyección de realidad aumentada.</string>
```

En Xcode: seleccione el target → **Info** → haga clic en "+" en la sección **Custom iOS Target Properties** → agregue "Privacy - Camera Usage Description".

### 5. Configurar el Deployment Target

1. Seleccione el target `ARDrillFace`
2. General → Deployment Info → **iOS 17.0**

### 6. Agregar ARKit y RealityKit

Ambos frameworks vienen incluidos en el SDK de iOS. No requieren instalación adicional.

En **Build Phases > Link Binary With Libraries**, verifique que estén:
- `ARKit.framework`
- `RealityKit.framework`

Si no están, agréguelos con el botón "+" y búsquelos por nombre.

### 7. Compilar y ejecutar

1. Seleccione su dispositivo físico (o simulador para Iteración 1)
2. Haga clic en **Run** (⌘R)
3. La aplicación mostrará el aviso de uso responsable al iniciar
4. Navegue a **Nueva inspección** para verificar el formulario
5. Acceda a **Biblioteca de mallas** para ver la plantilla de demostración

---

## Ejecutar las pruebas unitarias

1. Seleccione el scheme `ARDrillFaceTests`
2. Presione **⌘U** o Product → Test
3. Verifique que todos los tests pasen en el Test Navigator

### Tests incluidos en Iteración 1

| Archivo | Tests |
|---------|-------|
| `DrillPatternTests.swift` | Encoding DrillHole, igualdad por ID, conteo de collares, holesByCategory, isOperationallyValid, JSON roundtrip, repositorio in-memory, duplicado de ID |
| `LocalCoordinateSystemTests.swift` | worldPosition origen, eje X, eje Y, zOffset, translationOffset, rotationOffset 90°, coding roundtrip, origen no-cero |

---

## Verificar el funcionamiento de Iteración 1

Al ejecutar la aplicación debe ser posible:

- [ ] Ver el aviso de uso responsable y aceptarlo
- [ ] Ver la pantalla de inicio con el banner de compatibilidad LiDAR
- [ ] Ver la lista de inspecciones de demostración
- [ ] Crear una nueva inspección con el formulario
- [ ] Ver la pantalla de compatibilidad LiDAR (lista de capacidades del dispositivo)
- [ ] Acceder a la biblioteca de mallas y ver la plantilla GAL-4X4-PAR-001-DEMO
- [ ] Ver el diagrama esquemático 2D de la plantilla
- [ ] Ver el resumen de una inspección de demostración
- [ ] Acceder a configuraciones y ver la versión de la aplicación
- [ ] Ejecutar todas las pruebas unitarias sin errores

---

## Limitaciones conocidas de Iteración 1

- Las vistas de escaneo, calibración y proyección AR son placeholders (Iteraciones 2, 3, 5 y 6).
- No hay persistencia real: los datos se pierden al cerrar la aplicación (se agrega en Iteración 7).
- El importador de archivos JSON está implementado en el repositorio pero sin selector de archivos en la UI (Iteración 4).
- La estimación geométrica no está implementada (Iteración 3).
- El simulador no tiene LiDAR: el banner mostrará "LiDAR no disponible", que es el comportamiento correcto.

---

## Próxima iteración

Confirme que la Iteración 1 compila y ejecuta correctamente antes de avanzar.
La **Iteración 2** implementará la sesión ARKit con extracción de `ARMeshAnchor`,
visualización de la malla y el indicador de calidad de seguimiento.
