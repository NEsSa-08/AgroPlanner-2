# AgroPlanner – iOS SwiftUI

## Requisitos
- Xcode 15+  |  iOS 16+  |  Swift 5.9+

## Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `AgroPlannerApp.swift` | Entry point |
| `Models.swift` | Todos los modelos de datos |
| `AppState.swift` | Estado global + persistencia (UserDefaults) |
| `DataBase.swift` | 15 cultivos, 5 fertilizantes, 5 pesticidas precargados |
| `Theme.swift` | Paleta de colores verdes |
| `SharedComponents.swift` | SearchBar, StarRating, InfoCard, FlowLayout, etc. |
| `ContentView.swift` | Layout principal + router de páginas |
| `AppHeaderView.swift` | Barra superior verde |
| `SidebarView.swift` | Menú lateral con navegación |
| `PlantPotIcon.swift` | Ícono de maceta dibujado en SwiftUI |
| `HomeView.swift` | Dashboard con grid y gráficas |
| `DashboardCardView.swift` | Tarjeta del dashboard |
| `CultivosView.swift` | Lista con búsqueda, filtros, estaciones, tipos |
| `FertilizantesView.swift` | Lista con estrellas de dificultad/calidad |
| `PesticidasyView.swift` | Lista con plagas objetivo y efectividad |
| `CalendarioView.swift` | Siembra/Cosecha por mes |
| `MiCultivoView.swift` | Jardines con cuadrícula de parcelas |
| `OtherViews.swift` | Favoritos, Diario, Notificaciones, Opciones |

## Cómo usar en Xcode

1. **File → New → Project → App (SwiftUI)**
2. Nombre: `AgroPlanner`, Bundle ID a tu gusto
3. **Elimina** el `ContentView.swift` que genera Xcode
4. Arrastra **todos los `.swift`** al proyecto → marca *"Add to target: AgroPlanner"*
5. ▶ Ejecuta en simulador iPhone (iOS 16+)

## Funcionalidades implementadas

- ✅ Navegación por sidebar con animación spring
- ✅ Búsqueda y filtros por tipo en Cultivos
- ✅ Detalle de cultivo con meses de siembra/cosecha
- ✅ Favoritos (corazón) con persistencia
- ✅ Fertilizantes con estrellas de dificultad y calidad
- ✅ Pesticidas con plagas objetivo
- ✅ Calendario de siembra y cosecha por mes
- ✅ Jardines con cuadrícula 4×4 de parcelas
- ✅ Plantar cultivos en parcelas con barra de progreso
- ✅ Cosechar parcelas (tap largo o menú contextual)
- ✅ Múltiples jardines (agregar y renombrar)
- ✅ Diario con entradas vinculadas a cultivos
- ✅ Notificaciones automáticas de cosecha
- ✅ Opciones con reset de datos
- ✅ Persistencia completa en UserDefaults

## Agregar el Logo Pixel Art

1. Xcode → `Assets.xcassets` → arrastra `pixil-frame-0__1_.png` → nombre: `agroplanner_logo`
2. En `AppHeaderView.swift`, reemplaza el `ZStack` con:
```swift
Image("agroplanner_logo")
    .resizable().scaledToFit()
    .frame(width: 34, height: 34)
    .clipShape(Circle())
```
