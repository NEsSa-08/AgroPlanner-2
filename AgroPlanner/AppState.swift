import Foundation
import SwiftUI

class AppState: ObservableObject {
    @Published var cultivos: [Cultivo] = []
    @Published var fertilizantes: [Fertilizante] = []
    @Published var pesticidas: [Pesticida] = []
    @Published var jardines: [Jardin] = []
    @Published var diario: [EntradaDiario] = []

    // MARK: - Sesion
    @Published var isLoggedIn: Bool = false
    @Published var userEmail: String = ""
    @Published var userName: String = ""

    func iniciarSesion(email: String, nombre: String, cuentaNueva: Bool = false) {
        userEmail = email
        userName  = nombre.isEmpty ? email.components(separatedBy: "@").first ?? "Usuario" : nombre
        isLoggedIn = true
        UserDefaults.standard.set(userEmail, forKey: "ap_session_email")
        UserDefaults.standard.set(userName,  forKey: "ap_session_name")

        // Si es cuenta nueva, limpiar todos los datos personales para que empiece en blanco
        if cuentaNueva {
            jardines = [Jardin(nombre: "Jardín 1")]
            diario   = []
            savePersonalData()
        }
    }

    func cerrarSesion() {
        isLoggedIn = false; userEmail = ""; userName = ""
        UserDefaults.standard.removeObject(forKey: "ap_session_email")
        UserDefaults.standard.removeObject(forKey: "ap_session_name")
    }

    init() {
        // 1. Cargar catálogo desde SQLite (datos abundantes)
        let dbC = DatabaseManager.shared.loadCultivos()
        let dbF = DatabaseManager.shared.loadFertilizantes()
        let dbP = DatabaseManager.shared.loadPesticidas()

        cultivos      = dbC.isEmpty ? DataBase.cultivos      : dbC
        fertilizantes = dbF.isEmpty ? DataBase.fertilizantes : dbF
        pesticidas    = dbP.isEmpty ? DataBase.pesticidas    : dbP

        // 2. Datos personales desde UserDefaults
        loadPersonalData()
        if jardines.isEmpty { jardines = [Jardin(nombre: "Jardín 1")] }

        // 3. Restaurar sesión guardada
        if let email  = UserDefaults.standard.string(forKey: "ap_session_email"),
           let nombre = UserDefaults.standard.string(forKey: "ap_session_name") {
            userEmail = email; userName = nombre; isLoggedIn = true
        }
    }

    // MARK: - Derived
    var favoritos: [Cultivo] { cultivos.filter { $0.esFavorito } }

    func cultivosParaSiembra(mes: Int) -> [Cultivo] { cultivos.filter { $0.mesesSiembra.contains(mes) } }
    func cultivosParaCosecha(mes: Int) -> [Cultivo]  { cultivos.filter { $0.mesesCosecha.contains(mes) } }

    // MARK: - Chart Data Helpers

    var cultivosPorTipo: [(tipo: TipoCultivo, count: Int)] {
        var counts: [TipoCultivo: Int] = [:]
        for c in cultivos { counts[c.tipo, default: 0] += 1 }
        return TipoCultivo.allCases.compactMap { tipo in
            guard let n = counts[tipo], n > 0 else { return nil }
            return (tipo, n)
        }.sorted { $0.count > $1.count }
    }

    var cultivosPorMes: [(mes: Int, count: Int)] {
        (1...12).map { mes in (mes, cultivos.filter { $0.mesesSiembra.contains(mes) }.count) }
    }

    var cultivosPorEstacion: [(estacion: Estacion, count: Int)] {
        var counts: [Estacion: Int] = [:]
        for c in cultivos { for e in c.estaciones { counts[e, default: 0] += 1 } }
        return Estacion.allCases.map { est in (est, counts[est] ?? 0) }
    }

    // MARK: - Notificaciones
    var notificaciones: [NotificacionItem] {
        var items: [NotificacionItem] = []
        for jardin in jardines {
            for parcela in jardin.parcelas {
                if parcela.estado == "lista",
                   let nombre = parcela.cultivoNombre,
                   let emoji  = parcela.cultivoEmoji {
                    items.append(NotificacionItem(emoji: emoji,
                        titulo: "¡\(nombre) lista para cosechar!",
                        mensaje: "Tu \(nombre) en \(jardin.nombre) está lista. ¡Es momento de cosechar!",
                        tipo: .cosecha))
                }
            }
        }
        items.append(NotificacionItem(emoji: "💧", titulo: "Recordatorio de riego",
                                      mensaje: "Revisa la humedad del suelo de tus cultivos.", tipo: .riego))
        items.append(NotificacionItem(emoji: "🌱", titulo: "Bienvenido a AgroPlanner",
                                      mensaje: "Empieza a registrar tus cultivos y jardines.", tipo: .info))
        return items
    }

    // MARK: - Cultivos
    func toggleFavorito(_ cultivo: Cultivo) {
        guard let idx = cultivos.firstIndex(where: { $0.id == cultivo.id }) else { return }
        cultivos[idx].esFavorito.toggle()
        DatabaseManager.shared.toggleFavorito(id: cultivo.id, current: cultivo.esFavorito)
    }

    // MARK: - Jardines
    func agregarJardin(nombre: String? = nil) {
        jardines.append(Jardin(nombre: nombre ?? "Jardín \(jardines.count + 1)"))
        savePersonalData()
    }

    func renombrarJardin(id: UUID, nombre: String) {
        guard let idx = jardines.firstIndex(where: { $0.id == id }) else { return }
        jardines[idx].nombre = nombre; savePersonalData()
    }

    func eliminarJardin(id: UUID) { jardines.removeAll { $0.id == id }; savePersonalData() }

    func plantar(jardinIdx: Int, parcelaIdx: Int, cultivo: Cultivo) {
        guard jardinIdx < jardines.count, parcelaIdx < jardines[jardinIdx].parcelas.count else { return }
        let dias = cultivo.unidadTiempo == "meses" ? cultivo.tiempo * 30 : cultivo.tiempo * 7
        jardines[jardinIdx].parcelas[parcelaIdx].cultivoEmoji  = cultivo.emoji
        jardines[jardinIdx].parcelas[parcelaIdx].cultivoNombre = cultivo.nombre
        jardines[jardinIdx].parcelas[parcelaIdx].cultivoId     = cultivo.id
        jardines[jardinIdx].parcelas[parcelaIdx].fechaSiembra  = Date()
        jardines[jardinIdx].parcelas[parcelaIdx].tiempoDias    = dias
        savePersonalData()
    }

    func cosechar(jardinIdx: Int, parcelaIdx: Int) {
        guard jardinIdx < jardines.count, parcelaIdx < jardines[jardinIdx].parcelas.count else { return }
        jardines[jardinIdx].parcelas[parcelaIdx] = Parcela(); savePersonalData()
    }

    // MARK: - Diario
    func agregarEntrada(_ e: EntradaDiario) { diario.insert(e, at: 0); savePersonalData() }
    func eliminarEntrada(at offsets: IndexSet) { diario.remove(atOffsets: offsets); savePersonalData() }

    // MARK: - Persistence
    private func savePersonalData() { encode(jardines, key: "ap_jardines"); encode(diario, key: "ap_diario") }
    private func loadPersonalData() {
        jardines = decode([Jardin].self,        key: "ap_jardines") ?? []
        diario   = decode([EntradaDiario].self,  key: "ap_diario")  ?? []
    }
    private func encode<T: Encodable>(_ v: T, key: String) {
        guard let d = try? JSONEncoder().encode(v) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }
    private func decode<T: Decodable>(_ t: T.Type, key: String) -> T? {
        guard let d = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(t, from: d)
    }

    func resetJardinesYDiario() { jardines = [Jardin(nombre: "Jardín 1")]; diario = []; savePersonalData() }
}
