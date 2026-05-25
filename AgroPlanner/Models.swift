import Foundation
import SwiftUI

// MARK: - Estacion
enum Estacion: String, Codable, CaseIterable, Hashable {
    case primavera, verano, otono, invierno
    var emoji: String {
        switch self {
        case .primavera: return "🐝"
        case .verano:    return "☀️"
        case .otono:     return "🍂"
        case .invierno:  return "❄️"
        }
    }
    var nombre: String {
        switch self {
        case .primavera: return "Primavera"
        case .verano:    return "Verano"
        case .otono:     return "Otoño"
        case .invierno:  return "Invierno"
        }
    }
}

// MARK: - TipoCultivo
enum TipoCultivo: String, Codable, CaseIterable {
    case flor, fruto, verdura, hongo, cereal, legumbre
    var emoji: String {
        switch self {
        case .flor:     return "🌸"
        case .fruto:    return "🥭"
        case .verdura:  return "🥬"
        case .hongo:    return "🍄"
        case .cereal:   return "🌽"
        case .legumbre: return "🫘"
        }
    }
    var nombre: String { rawValue.capitalized }
}

// MARK: - Cultivo
struct Cultivo: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var nombre: String
    var descripcion: String
    var tiempo: Int
    var unidadTiempo: String   // "semanas" | "meses"
    var estaciones: [Estacion]
    var tipo: TipoCultivo
    var emoji: String
    var esFavorito: Bool = false
    var mesesSiembra: [Int] = []   // 1-12
    var mesesCosecha: [Int] = []   // 1-12

    static func == (lhs: Cultivo, rhs: Cultivo) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// MARK: - Fertilizante
struct Fertilizante: Identifiable, Codable {
    var id: UUID = UUID()
    var nombre: String
    var descripcion: String
    var comoHacerlo: String
    var dificultad: Int   // 1-5
    var calidad: Int      // 1-5
    var emoji: String
}

// MARK: - Pesticida
struct Pesticida: Identifiable, Codable {
    var id: UUID = UUID()
    var nombre: String
    var descripcion: String
    var comoHacerlo: String
    var dificultad: Int
    var efectividad: Int
    var emoji: String
    var plagasObjetivo: [String] = []
}

// MARK: - Parcela
struct Parcela: Identifiable, Codable {
    var id: UUID = UUID()
    var cultivoEmoji: String?  = nil
    var cultivoNombre: String? = nil
    var cultivoId: UUID?       = nil
    var fechaSiembra: Date?    = nil
    var tiempoDias: Int?       = nil

    var estado: String {
        guard let fecha = fechaSiembra, let dias = tiempoDias, dias > 0 else { return "vacia" }
        let elapsed = max(0, Calendar.current.dateComponents([.day], from: fecha, to: Date()).day ?? 0)
        if elapsed >= dias          { return "lista" }
        if elapsed >= max(1, dias / 2) { return "creciendo" }
        return "sembrada"
    }

    var progreso: Double {
        guard let fecha = fechaSiembra, let dias = tiempoDias, dias > 0 else { return 0 }
        let elapsed = max(0, Calendar.current.dateComponents([.day], from: fecha, to: Date()).day ?? 0)
        return min(1.0, Double(elapsed) / Double(dias))
    }
}

// MARK: - Jardin
struct Jardin: Identifiable, Codable {
    var id: UUID = UUID()
    var nombre: String
    var filas: Int = 4
    var columnas: Int = 4
    var parcelas: [Parcela]

    init(nombre: String, filas: Int = 4, columnas: Int = 4) {
        self.nombre = nombre
        self.filas = filas
        self.columnas = columnas
        self.parcelas = (0 ..< (filas * columnas)).map { _ in Parcela() }
    }
}

// MARK: - Diario
struct EntradaDiario: Identifiable, Codable {
    var id: UUID = UUID()
    var titulo: String
    var contenido: String
    var fecha: Date = Date()
    var emoji: String = "🌱"
    var cultivoNombre: String? = nil
}

// MARK: - Notificacion
struct NotificacionItem: Identifiable {
    let id = UUID()
    let emoji: String
    let titulo: String
    let mensaje: String
    let tipo: TipoNoti
}
enum TipoNoti {
    case cosecha, riego, info, alerta
    var color: Color {
        switch self {
        case .cosecha: return .green
        case .riego:   return .blue
        case .info:    return .gray
        case .alerta:  return .orange
        }
    }
}
