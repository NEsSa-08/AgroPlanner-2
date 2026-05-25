import SwiftUI

// MARK: - AgroPlanner Color Theme
extension Color {
    static let agroGreenDark    = Color(red: 0.18, green: 0.49, blue: 0.20)   // #2E7D32
    static let agroGreen        = Color(red: 0.30, green: 0.65, blue: 0.22)   // #4DA838
    static let agroGreenLight   = Color(red: 0.56, green: 0.80, blue: 0.34)   // #8ECC57
    static let agroGreenBg      = Color(red: 0.88, green: 0.96, blue: 0.84)   // #E0F5D6
    static let agroCardGreen    = Color(red: 0.45, green: 0.72, blue: 0.18)   // #73B72E
    static let agroYellow       = Color(red: 0.95, green: 0.80, blue: 0.10)   // #F2CC1A
    static let agroSidebarBg    = Color(red: 0.95, green: 0.99, blue: 0.93)   // #F2FCE0
    static let agroTextDark     = Color(red: 0.12, green: 0.30, blue: 0.10)   // #1F4D1A
}

// MARK: - Chart data models
struct CropChartData: Identifiable {
    let id = UUID()
    let name: String
    let value: Double
    let color: Color
}

// MARK: - Navigation Items
enum AgroSection: String, CaseIterable {
    case inicio       = "INICIO"
    case cultivos     = "CULTIVOS"
    case favoritos    = "FAVORITOS"
    case calendario   = "CALENDARIO"
    case fertilizante = "FERTILIZANTE"
    case pesticidas   = "PESTICIDAS"
    case diario       = "DIARIO"
    // MI CULTIVO group
    case miCultivo       = "MI CULTIVO"
    case notificaciones  = "NOTIFICACIONES"
    case opciones        = "OPCIONES"
    case salir           = "SALIR"
}

struct NavItem: Identifiable {
    let id = UUID()
    let title: String
    let section: AgroSection
    var isGroupHeader: Bool = false
}

// MARK: - Dashboard Card Model
struct DashboardCard: Identifiable {
    let id = UUID()
    let title: String
    let iconName: String   // SF Symbol name used as fallback
    let color: Color
    let section: AgroSection
}
