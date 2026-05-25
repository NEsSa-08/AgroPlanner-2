import Foundation
import SQLite3

// MARK: - DatabaseManager (SQLite)

final class DatabaseManager {
    static let shared = DatabaseManager()
    private var db: OpaquePointer?

    private init() {
        openDatabase()
        createTables()
        seedDataIfNeeded()
    }

    deinit { sqlite3_close(db) }

    // MARK: - Setup

    private func openDatabase() {
        let path = FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("AgroPlanner.db").path
        guard sqlite3_open(path, &db) == SQLITE_OK else { return }
        sqlite3_exec(db, "PRAGMA journal_mode=WAL;", nil, nil, nil)
    }

    private func exec(_ sql: String) {
        var err: UnsafeMutablePointer<Int8>?
        if sqlite3_exec(db, sql, nil, nil, &err) != SQLITE_OK, let e = err {
            print("SQL Error: \(String(cString: e))")
        }
    }

    // MARK: - Generic Execute (String-safe helper)

    @discardableResult
    private func run(_ sql: String, _ args: Any?...) -> Bool {
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return false }
        var nsStrings: [NSString] = []
        for (i, arg) in args.enumerated() {
            let idx = Int32(i + 1)
            switch arg {
            case let s as String:
                let ns = s as NSString; nsStrings.append(ns)
                sqlite3_bind_text(stmt, idx, ns.utf8String, -1, nil)
            case let n as Int:    sqlite3_bind_int(stmt, idx, Int32(n))
            case let d as Double: sqlite3_bind_double(stmt, idx, d)
            default:              sqlite3_bind_null(stmt, idx)
            }
        }
        return sqlite3_step(stmt) == SQLITE_DONE
    }

    // MARK: - Create Tables

    private func createTables() {
        exec("""
        CREATE TABLE IF NOT EXISTS ap_cultivos (
            id TEXT PRIMARY KEY, nombre TEXT, descripcion TEXT,
            tiempo INTEGER, unidadTiempo TEXT, estaciones TEXT,
            tipo TEXT, emoji TEXT, esFavorito INTEGER DEFAULT 0,
            mesesSiembra TEXT, mesesCosecha TEXT
        );
        """)
        exec("""
        CREATE TABLE IF NOT EXISTS ap_fertilizantes (
            id TEXT PRIMARY KEY, nombre TEXT, descripcion TEXT,
            comoHacerlo TEXT, dificultad INTEGER, calidad INTEGER, emoji TEXT
        );
        """)
        exec("""
        CREATE TABLE IF NOT EXISTS ap_pesticidas (
            id TEXT PRIMARY KEY, nombre TEXT, descripcion TEXT,
            comoHacerlo TEXT, dificultad INTEGER, efectividad INTEGER,
            emoji TEXT, plagasObjetivo TEXT
        );
        """)
        exec("""
        CREATE TABLE IF NOT EXISTS ap_usuarios (
            id TEXT PRIMARY KEY, email TEXT UNIQUE NOT NULL,
            nombre TEXT NOT NULL, password TEXT NOT NULL,
            fechaRegistro REAL DEFAULT 0
        );
        """)
        exec("CREATE TABLE IF NOT EXISTS ap_seed (key TEXT PRIMARY KEY);")
    }

    // MARK: - Seed Control

    private func isSeedDone(_ key: String) -> Bool {
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        let sql = "SELECT 1 FROM ap_seed WHERE key=?;"
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return false }
        let ns = key as NSString
        sqlite3_bind_text(stmt, 1, ns.utf8String, -1, nil)
        return sqlite3_step(stmt) == SQLITE_ROW
    }

    private func seedDataIfNeeded() {
        if !isSeedDone("cultivos_v3")     { seedCultivos();      run("INSERT OR IGNORE INTO ap_seed VALUES (?)", "cultivos_v3") }
        if !isSeedDone("fertilizantes_v3"){ seedFertilizantes(); run("INSERT OR IGNORE INTO ap_seed VALUES (?)", "fertilizantes_v3") }
        if !isSeedDone("pesticidas_v3")   { seedPesticidas();    run("INSERT OR IGNORE INTO ap_seed VALUES (?)", "pesticidas_v3") }
    }

    // MARK: - Seed Cultivos (30 plantas)

    private func insertCultivo(_ nombre: String, _ desc: String, _ tiempo: Int,
                                _ unidad: String, _ estaciones: String, _ tipo: String,
                                _ emoji: String, _ siembra: [Int], _ cosecha: [Int]) {
        run("""
        INSERT OR IGNORE INTO ap_cultivos
        (id,nombre,descripcion,tiempo,unidadTiempo,estaciones,tipo,emoji,mesesSiembra,mesesCosecha)
        VALUES (?,?,?,?,?,?,?,?,?,?);
        """,
        UUID().uuidString, nombre, desc, tiempo, unidad, estaciones, tipo, emoji,
        siembra.map(String.init).joined(separator: ","),
        cosecha.map(String.init).joined(separator: ","))
    }

    private func seedCultivos() {
        let data: [(String,String,Int,String,String,String,String,[Int],[Int])] = [
            ("Maíz Criollo","Cereal básico de la milpa chiapaneca. Requiere sol abundante, calor y buena humedad. Símbolo de la cultura mexicana.",4,"meses","verano","cereal","🌽",[3,4,5],[7,8,9]),
            ("Frijol Negro","Legumbre base de la dieta chiapaneca. Fija nitrógeno en el suelo. Excelente compañero del maíz en la milpa.",3,"meses","verano,primavera","legumbre","🫘",[4,5],[7,8,9]),
            ("Chile de Agua","Condimento esencial de la gastronomía chiapaneca. Picante intenso. Requiere sol directo y calor constante.",3,"meses","verano,primavera","fruto","🌶️",[2,3,4],[5,6,7,8]),
            ("Tomate Bola","Fruto versátil y muy usado en cocina mexicana. Necesita soporte, mucho sol y riego regular.",3,"meses","primavera,verano","fruto","🍅",[2,3,4],[5,6,7]),
            ("Aguacate Hass","Fruto tropical de alto valor comercial. Árbol de larga vida productiva. Típico del sur de México.",12,"meses","primavera,verano","fruto","🥑",[2,3],[6,7,8]),
            ("Plátano Tabasco","Fruta tropical de clima cálido-húmedo. Muy productivo una vez establecido. Zona costera de Chiapas.",10,"meses","verano,primavera","fruto","🍌",[2,3],[11,12]),
            ("Fresa","Fruto de temporada muy apreciado en los Altos de Chiapas. Requiere riego constante y suelo ácido bien drenado.",6,"meses","primavera,verano","fruto","🍓",[2,3],[5,6,7,8]),
            ("Brócoli","Verdura crucífera rica en vitaminas C y K. Prefiere clima frío. Muy popular en comunidades de altura.",3,"meses","invierno,primavera","verdura","🥦",[1,2,9],[3,4,5,11]),
            ("Lechuga Romana","Variedad crujiente y nutritiva. Tolera bien el clima frío de los Altos. Ciclo de producción corto.",2,"meses","primavera,otono","verdura","🥬",[1,9,10],[3,4,11,12]),
            ("Zanahoria","Raíz rica en betacaroteno. Necesita suelo suelto y profundo. Excelente para consumo crudo o cocido.",3,"meses","primavera,otono","verdura","🥕",[2,3,9],[5,6,11]),
            ("Cebolla Blanca","Bulbo esencial en la cocina mexicana. Resistente y de bajo mantenimiento. Amplia demanda local.",4,"meses","primavera,invierno","verdura","🧅",[1,2,10],[4,5,6]),
            ("Calabaza Criolla","Cucurbitácea tradicional. Fruto, flores y semillas son comestibles. Necesita espacio y mucho sol.",3,"meses","verano,primavera","verdura","🎃",[3,4],[6,7,8]),
            ("Epazote","Hierba aromática tradicional. Indispensable para frijoles negros y guisos chiapanecos. Muy fácil de cultivar.",1,"meses","primavera,verano,otono","flor","🌿",[3,4,5,9],[4,5,6,10,11]),
            ("Cilantro","Hierba de sabor intenso y aromático. Esencial en la cocina mexicana. Ciclo muy corto de cosecha.",1,"meses","primavera,otono,invierno","flor","🌿",[1,2,9,10,11],[2,3,10,11,12]),
            ("Albahaca","Hierba aromática mediterránea adaptada al trópico. Repele insectos y se usa en cocina italiana y local.",1,"meses","primavera,verano","flor","🌿",[3,4,5,6],[4,5,6,7,8]),
            ("Menta","Planta aromática y medicinal de crecimiento vigoroso. Ideal para tés. Requiere mucha agua y algo de sombra.",2,"meses","primavera,verano,otono","flor","🌿",[2,3,4,9],[4,5,6,7,10]),
            ("Hierbabuena","Planta medicinal muy usada en México. Crece fácilmente con poca atención. Múltiples usos culinarios.",2,"meses","primavera,verano,otono","flor","🌿",[2,3,4,9],[4,5,6,7,10,11]),
            ("Pepino","Fruto refrescante con alto contenido de agua. Crece rápido con tutor y sol abundante. Muy demandado.",2,"meses","primavera,verano","fruto","🥒",[3,4,5],[5,6,7]),
            ("Chayote","Cucurbitácea trepadora muy popular en Chiapas. El fruto, la guía y la raíz son comestibles.",4,"meses","verano,otono","fruto","🥬",[3,4],[7,8,9,10]),
            ("Rábano","Raíz de ciclo muy corto y sabor picante. Excelente para cultivo en maceta. Muy rápido de cosechar.",1,"meses","primavera,otono,invierno","verdura","🌱",[1,2,9,10,11,12],[2,3,10,11,12]),
            ("Ajo","Bulbo aromático e indispensable en la cocina. Propiedades fungicidas naturales. Almacenamiento prolongado.",5,"meses","invierno,otono","verdura","🧄",[10,11],[3,4,5]),
            ("Papaya","Fruta tropical de rápido crecimiento. Rica en papaína y enzimas digestivas. Requiere clima cálido.",8,"meses","verano,primavera","fruto","🍈",[2,3,4],[9,10,11]),
            ("Mango Ataulfo","Mango de pulpa cremosa y sabor intenso. Muy apreciado en el mercado local y de exportación.",18,"meses","verano","fruto","🥭",[1,2],[4,5,6]),
            ("Jamaica","Flor medicinal y refrescante. La infusión de jamaica es muy popular en todo México. Alta demanda.",3,"meses","verano,otono","flor","🌺",[4,5,6],[8,9,10]),
            ("Nopal","Cactácea con alto valor nutritivo. Resistente a la sequía y de bajo mantenimiento. Adaptable.",6,"meses","primavera,verano","verdura","🌵",[2,3,4],[7,8,9,10]),
            ("Amaranto","Cereal ancestral de alto valor proteico. Resistente y adaptable a diferentes climas del país.",4,"meses","verano,primavera","cereal","🌾",[3,4,5],[7,8,9]),
            ("Hongo Seta","Cultivo de hongo en sustrato de paja. Alta rentabilidad en espacios pequeños. Requiere oscuridad y humedad.",2,"semanas","otono,verano","hongo","🍄",[8,9,10],[9,10,11]),
            ("Berro","Planta acuática rica en hierro y vitaminas. Necesita mucha agua y poca luz solar directa.",1,"meses","invierno,primavera","verdura","🥬",[11,12,1,2],[12,1,2,3,4]),
            ("Flor de Naranja","Flor ornamental muy aromática. Atrae polinizadores y es base de miel artesanal y aguas frescas.",3,"meses","primavera,verano","flor","🌸",[2,3,4],[5,6,7]),
            ("Quintonil","Hierba comestible silvestre muy nutritiva. Crece en Chiapas y se usa en guisos tradicionales locales.",2,"meses","primavera,verano,otono","verdura","🥬",[3,4,5,9],[5,6,7,10,11]),
        ]
        exec("BEGIN TRANSACTION;")
        for d in data { insertCultivo(d.0,d.1,d.2,d.3,d.4,d.5,d.6,d.7,d.8) }
        exec("COMMIT;")
    }

    // MARK: - Seed Fertilizantes (15)

    private func insertFertilizante(_ nombre: String, _ desc: String, _ como: String,
                                     _ dif: Int, _ cal: Int, _ emoji: String) {
        run("""
        INSERT OR IGNORE INTO ap_fertilizantes (id,nombre,descripcion,comoHacerlo,dificultad,calidad,emoji)
        VALUES (?,?,?,?,?,?,?);
        """, UUID().uuidString, nombre, desc, como, dif, cal, emoji)
    }

    private func seedFertilizantes() {
        let data: [(String,String,String,Int,Int,String)] = [
            ("Composta Doméstica",
             "Abono orgánico hecho de restos de comida y jardín. Mejora la estructura del suelo y aporta nutrientes esenciales. Base de la agricultura orgánica.",
             "Acumula restos orgánicos (cáscaras, hojas secas, pasto) en capas alternadas de húmedo y seco. Humecta regularmente y voltea cada 2 semanas. Listo en 2-3 meses cuando huela a tierra fresca.",
             1, 4, "🪱"),
            ("Abono Verde",
             "Plantas leguminosas incorporadas al suelo para enriquecerlo de forma completamente natural. Ideal antes de siembra principal.",
             "Siembra trébol, alfalfa o chícharo. Cuando florezcan, córtalas y voltéalas al suelo con azadón. Espera 3 semanas antes de plantar el siguiente cultivo.",
             3, 4, "🌿"),
            ("Fertilizante Mineral NPK",
             "Mezcla de nitrógeno, fósforo y potasio de liberación controlada. Para cultivos exigentes con altas demandas nutritivas.",
             "Mezcla partes iguales de roca fosfórica, sulfato de potasio y urea. Aplica 50 g por m² e incorpora al suelo antes de plantar. Riega después de aplicar.",
             4, 5, "⚗️"),
            ("Té de Lombriz",
             "Líquido nutritivo extraído del vermicompost. Excelente para plantas en maceta, trasplantes y cultivos en etapa de crecimiento activo.",
             "Diluye 1 parte de vermicompost en 10 de agua. Agita bien y deja reposar 24 horas con aireación. Cuela con manta y aplica directamente a la raíz o al follaje.",
             2, 5, "🫙"),
            ("Purín de Ortigas",
             "Biofertilizante líquido muy rico en nitrógeno y micronutrientes. Ideal para plantas en fase de crecimiento vegetativo vigoroso.",
             "Macera 1 kg de ortigas frescas en 10 L de agua durante 2 semanas en recipiente tapado. Cuela bien y diluye al 1:10 antes de aplicar al pie de las plantas.",
             2, 3, "🌱"),
            ("Bocashi",
             "Abono fermentado de origen japonés adaptado en México. Alta concentración de microorganismos benéficos para suelos agrícolas.",
             "Mezcla salvado de trigo, gallinaza, carbón, melaza y microorganismos eficientes. Fermenta durante 15 días en pila tapada. Voltea cada 2 días. Aplica 2 kg por m² al voleo.",
             3, 5, "🌾"),
            ("Humus de Lombriz Sólido",
             "El abono orgánico más completo y equilibrado. Producto de la digestión de lombrices californiana sobre materia orgánica.",
             "Establece una cama de lombrices con estiércol maduro. Alimenta con restos orgánicos triturados cada semana. Cosecha el humus de la parte inferior después de 3-4 meses.",
             2, 5, "🪱"),
            ("Ceniza de Madera",
             "Fuente rápida de potasio y calcio. Alcaliniza el suelo. Ideal para suelos ácidos tropicales como los de Chiapas.",
             "Usa ceniza fría de madera sin pintura ni barniz. Aplica 100-200 g por m² directamente al suelo. No mezcles con abonos nitrogenados. Incorpora ligeramente con rastrillo.",
             1, 3, "🔥"),
            ("Purín de Algas Marinas",
             "Biofertilizante rico en minerales, aminoácidos y hormonas de crecimiento naturales. Reduce el estrés hídrico en las plantas.",
             "Remoja 500 g de algas secas en 10 L de agua durante 48 horas. Cuela y diluye al 1:5 con agua. Aplica al follaje en horas frescas del día. Repite cada 15 días.",
             2, 4, "🌊"),
            ("Gallinaza Compostada",
             "Estiércol de gallina compostado. Alto contenido de nitrógeno y fósforo. Uno de los abonos más potentes disponibles.",
             "Usa gallinaza con al menos 3 meses de compostaje para evitar quemas. Aplica 3-5 kg por m² de suelo. Incorpora con azadón y riega abundantemente para activar nutrientes.",
             1, 4, "🐔"),
            ("Lombricomposta de Frutas",
             "Vermicompost enriquecido con residuos de frutas tropicales. Muy rico en azúcares y microorganismos benéficos activos.",
             "Alimenta a tus lombrices exclusivamente con restos de frutas (papaya, mango, plátano) durante 2 meses. El vermicompost resultante es especialmente rico en energía para microbiota del suelo.",
             2, 5, "🍌"),
            ("Abono de Pescado",
             "Emulsión de residuos de pescado muy rica en nitrógeno y fósforo. Actúa rápido. Muy popular en agricultura costera.",
             "Mezcla restos de pescado con agua y azúcar morena al 3%. Fermenta en recipiente cerrado por 30 días. Cuela y diluye al 1:100 para aplicación foliar o al suelo.",
             3, 4, "🐟"),
            ("Biofertilizante de Microorganismos",
             "Consorcio de bacterias fijadoras de nitrógeno y solubilizadoras de fósforo. Mejora disponibilidad de nutrientes del suelo.",
             "Inocula semillas o plantas con el biofertilizante antes de plantar. Aplica directamente al suelo húmedo. Protege de la luz solar directa. Usa dentro de las 24 horas de apertura.",
             3, 5, "🔬"),
            ("Melaza Agrícola",
             "Subproducto de la industria azucarera. Fuente de energía para microorganismos del suelo. Activa la vida microbiana rápidamente.",
             "Diluye 1 litro de melaza en 20 litros de agua. Aplica directamente al suelo como drench o mezclada con otros abonos líquidos. Repite cada 30 días para mantener actividad.",
             1, 3, "🍯"),
            ("Zeolita y Lombricomposta",
             "Mezcla de mineral natural zeolita con vermicompost. La zeolita retiene agua y nutrientes, liberándolos gradualmente al cultivo.",
             "Mezcla 1 parte de zeolita granular con 2 partes de lombricomposta madura. Incorpora 500 g por m² en el suelo antes de plantar. Reduce frecuencia de riego hasta 30%.",
             3, 5, "💎"),
        ]
        exec("BEGIN TRANSACTION;")
        for d in data { insertFertilizante(d.0,d.1,d.2,d.3,d.4,d.5) }
        exec("COMMIT;")
    }

    // MARK: - Seed Pesticidas (15)

    private func insertPesticida(_ nombre: String, _ desc: String, _ como: String,
                                  _ dif: Int, _ efect: Int, _ emoji: String, _ plagas: String) {
        run("""
        INSERT OR IGNORE INTO ap_pesticidas (id,nombre,descripcion,comoHacerlo,dificultad,efectividad,emoji,plagasObjetivo)
        VALUES (?,?,?,?,?,?,?,?);
        """, UUID().uuidString, nombre, desc, como, dif, efect, emoji, plagas)
    }

    private func seedPesticidas() {
        let data: [(String,String,String,Int,Int,String,String)] = [
            ("Jabón de Potasio",
             "Insecticida de contacto suave y biodegradable. No daña insectos benéficos cuando ya está seco. Ideal para inicio de infestaciones.",
             "Disuelve 10 ml de jabón de potasio puro en 1 L de agua. Aplica directamente sobre las plagas con atomizador, cubriendo el envés y haz de las hojas.",
             1, 3, "🫧", "Pulgones,Mosca blanca,Cochinillas"),
            ("Caldo Bordelés",
             "Fungicida preventivo clásico a base de sulfato de cobre y cal. Muy efectivo contra enfermedades fúngicas en todo tipo de cultivos.",
             "Disuelve 100 g de sulfato de cobre en 5 L de agua. Aparte, disuelve 100 g de cal viva en otros 5 L. Mezcla ambas soluciones lentamente. Aplica de inmediato.",
             3, 5, "🔵", "Mildiu,Oidio,Botritis,Antracnosis"),
            ("Aceite de Neem",
             "Bioplaguicida de origen vegetal con amplio espectro de acción. Actúa como insecticida, fungicida y repelente duradero.",
             "Mezcla 5 ml de aceite de neem + 2 ml de jabón neutro en 1 L de agua tibia. Agita bien. Aplica al anochecer para evitar quemaduras en el follaje.",
             2, 5, "🌰", "Insectos,Hongos,Ácaros,Nematodos"),
            ("Extracto de Ajo",
             "Repelente natural con propiedades fungicidas y bactericidas. Inocuo para humanos y fauna benéfica del jardín.",
             "Licúa 5 dientes de ajo en 500 ml de agua. Cuela muy bien con manta y diluye en 5 L. Aplica en hojas y tallos cada 7 días durante la temporada.",
             1, 3, "🧄", "Pulgones,Hongos,Bacterias"),
            ("Trampa Amarilla Adhesiva",
             "Trampa adhesiva para monitorear y capturar insectos voladores plagas. No requiere químicos. Excelente para monitoreo.",
             "Corta cartón o plástico amarillo (25×20 cm). Cúbrelo con vaselina o pegamento para insectos. Colócalo a la altura de las plantas y cambia cada 2 semanas.",
             1, 2, "🟡", "Mosca blanca,Trips,Minadores,Fungus gnats"),
            ("Bacillus thuringiensis",
             "Bacteria natural específica para control de orugas y larvas de lepidópteros. No afecta otros seres vivos. Altamente efectivo.",
             "Mezcla la dosis recomendada en etiqueta (generalmente 2-4 g/L) en agua. Aplica al follaje en horas frescas. Las orugas al ingerir hojas tratadas mueren en 24-48 horas.",
             2, 5, "🦠", "Orugas,Larvas de mariposa,Gusanos del fruto"),
            ("Purín de Cola de Caballo",
             "Fungicida preventivo natural rico en sílice. Refuerza las paredes celulares de las plantas haciéndolas más resistentes.",
             "Hierve 50 g de cola de caballo seca en 5 L de agua por 30 min. Enfría, cuela y diluye al 1:5. Aplica al follaje cada semana como preventivo de hongos.",
             2, 3, "🌿", "Oidio,Mildiu,Roña,Roya"),
            ("Tierra de Diatomeas",
             "Polvo mineral formado por algas fosilizadas. Actúa por abrasión sobre el exoesqueleto de los insectos. 100% natural e inocuo.",
             "Aplica el polvo directamente sobre el sustrato y en la base de las plantas. Para insectos en follaje, espolvorea uniformemente. Reaplica después de lluvias o riegos.",
             1, 4, "🪨", "Babosas,Caracoles,Hormigas,Trips"),
            ("Extracto de Propóleo",
             "Antiséptico natural producido por las abejas. Excelente para tratar heridas de poda y prevenir infecciones bacterianas y fúngicas.",
             "Diluye tintura de propóleo al 30% en agua (1:10). Aplica con pincel en cortes de poda o como spray preventivo en partes afectadas. Repite cada 7 días.",
             2, 4, "🍯", "Bacterias,Hongos,Virus de plantas"),
            ("Caldo Sulfocálcico",
             "Fungicida e insecticida preventivo a base de cal y azufre. Eficaz en invierno contra huevos de insectos hibernantes.",
             "Hierve 1 kg de azufre sublimado + 2 kg de cal viva en 10 L de agua por 1 hora hasta obtener color naranja. Diluye al 1:10 para aplicar en reposo invernal.",
             4, 5, "🟠", "Escamas,Ácaros,Hongos,Huevos de insectos"),
            ("Extracto de Cebolla",
             "Repelente natural con propiedades bactericidas. La aliina de la cebolla actúa como barrera química contra múltiples plagas.",
             "Licúa 2 cebollas medianas en 500 ml de agua. Cuela bien y diluye en 5 L de agua. Aplica cada 5 días como spray sobre follaje y tallos afectados.",
             1, 2, "🧅", "Pulgones,Hormigas,Trips"),
            ("Trampa de Feromonas",
             "Atrae y captura insectos macho mediante feromonas sintéticas. Ideal para monitoreo de poblaciones y control masivo.",
             "Coloca la feromona específica en el dispensador de la trampa. Ubica a 1-1.5 m del suelo entre los cultivos. Revisa y vacía semanalmente. Cambia feromona mensualmente.",
             2, 4, "📦", "Picudo del aguacate,Gusano del fruto,Polillas"),
            ("Bicarbonato de Sodio",
             "Fungicida casero de acción preventiva. Altera el pH superficial de las hojas impidiendo el desarrollo de hongos.",
             "Disuelve 10 g de bicarbonato en 1 L de agua con 5 ml de aceite vegetal y agita bien. Aplica semanalmente como preventivo en cultivos propensos a oidio y botrytis.",
             1, 2, "🧂", "Oidio,Mildiu,Botrytis"),
            ("Piretrina Natural",
             "Insecticida de origen botánico (crisantemo). Acción rápida de contacto. Se degrada rápidamente sin dejar residuos tóxicos.",
             "Prepara extracto de flores de crisantemo seco (100 g en 5 L de agua, macerar 24 h). Cuela y aplica directamente sobre las plagas. Actúa en minutos pero se degrada en horas.",
             3, 4, "🌼", "Moscas,Mosquitos,Cucarachas,Pulgas,Pulgones"),
            ("Trichoderma harzianum",
             "Hongo benéfico controlador de enfermedades del suelo. Coloniza la rizósfera protegiendo las raíces de patógenos fúngicos.",
             "Mezcla el polvo de Trichoderma con agua (dosis del fabricante). Aplica al suelo o sustrato antes de sembrar. Inocula raíces en trasplante. Evita mezclar con fungicidas.",
             3, 5, "🔬", "Fusarium,Pythium,Rhizoctonia,Pudrición de raíz"),
        ]
        exec("BEGIN TRANSACTION;")
        for d in data { insertPesticida(d.0,d.1,d.2,d.3,d.4,d.5,d.6) }
        exec("COMMIT;")
    }

    // MARK: - Load Catalogs

    func loadCultivos() -> [Cultivo] {
        var list: [Cultivo] = []
        let sql = "SELECT id,nombre,descripcion,tiempo,unidadTiempo,estaciones,tipo,emoji,esFavorito,mesesSiembra,mesesCosecha FROM ap_cultivos ORDER BY nombre;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return list }
        while sqlite3_step(stmt) == SQLITE_ROW {
            let id        = UUID(uuidString: String(cString: sqlite3_column_text(stmt, 0))) ?? UUID()
            let nombre    = String(cString: sqlite3_column_text(stmt, 1))
            let desc      = String(cString: sqlite3_column_text(stmt, 2))
            let tiempo    = Int(sqlite3_column_int(stmt, 3))
            let unidad    = String(cString: sqlite3_column_text(stmt, 4))
            let estStr    = String(cString: sqlite3_column_text(stmt, 5))
            let tipoStr   = String(cString: sqlite3_column_text(stmt, 6))
            let emoji     = String(cString: sqlite3_column_text(stmt, 7))
            let fav       = sqlite3_column_int(stmt, 8) == 1
            let siembraStr = String(cString: sqlite3_column_text(stmt, 9))
            let cosechaStr = String(cString: sqlite3_column_text(stmt, 10))

            let estaciones = estStr.split(separator: ",").compactMap { Estacion(rawValue: String($0)) }
            let tipo       = TipoCultivo(rawValue: tipoStr) ?? .verdura
            let siembra    = siembraStr.split(separator: ",").compactMap { Int($0) }
            let cosecha    = cosechaStr.split(separator: ",").compactMap { Int($0) }

            list.append(Cultivo(id: id, nombre: nombre, descripcion: desc,
                                tiempo: tiempo, unidadTiempo: unidad,
                                estaciones: estaciones, tipo: tipo, emoji: emoji,
                                esFavorito: fav, mesesSiembra: siembra, mesesCosecha: cosecha))
        }
        return list
    }

    func loadFertilizantes() -> [Fertilizante] {
        var list: [Fertilizante] = []
        let sql = "SELECT id,nombre,descripcion,comoHacerlo,dificultad,calidad,emoji FROM ap_fertilizantes ORDER BY nombre;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return list }
        while sqlite3_step(stmt) == SQLITE_ROW {
            list.append(Fertilizante(
                id: UUID(uuidString: String(cString: sqlite3_column_text(stmt, 0))) ?? UUID(),
                nombre: String(cString: sqlite3_column_text(stmt, 1)),
                descripcion: String(cString: sqlite3_column_text(stmt, 2)),
                comoHacerlo: String(cString: sqlite3_column_text(stmt, 3)),
                dificultad: Int(sqlite3_column_int(stmt, 4)),
                calidad: Int(sqlite3_column_int(stmt, 5)),
                emoji: String(cString: sqlite3_column_text(stmt, 6))))
        }
        return list
    }

    func loadPesticidas() -> [Pesticida] {
        var list: [Pesticida] = []
        let sql = "SELECT id,nombre,descripcion,comoHacerlo,dificultad,efectividad,emoji,plagasObjetivo FROM ap_pesticidas ORDER BY nombre;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return list }
        while sqlite3_step(stmt) == SQLITE_ROW {
            let plagasStr = String(cString: sqlite3_column_text(stmt, 7))
            list.append(Pesticida(
                id: UUID(uuidString: String(cString: sqlite3_column_text(stmt, 0))) ?? UUID(),
                nombre: String(cString: sqlite3_column_text(stmt, 1)),
                descripcion: String(cString: sqlite3_column_text(stmt, 2)),
                comoHacerlo: String(cString: sqlite3_column_text(stmt, 3)),
                dificultad: Int(sqlite3_column_int(stmt, 4)),
                efectividad: Int(sqlite3_column_int(stmt, 5)),
                emoji: String(cString: sqlite3_column_text(stmt, 6)),
                plagasObjetivo: plagasStr.split(separator: ",").map(String.init)))
        }
        return list
    }

    // MARK: - Toggle Favorito

    func toggleFavorito(id: UUID, current: Bool) {
        run("UPDATE ap_cultivos SET esFavorito=? WHERE id=?;", current ? 0 : 1, id.uuidString)
    }

    // MARK: - User Management

    func registerUser(email: String, nombre: String, password: String) -> Bool {
        return run("""
        INSERT OR IGNORE INTO ap_usuarios (id,email,nombre,password,fechaRegistro)
        VALUES (?,?,?,?,?);
        """, UUID().uuidString, email, nombre, password, Date().timeIntervalSince1970)
    }

    func loginUser(email: String, password: String) -> (nombre: String, email: String)? {
        let sql = "SELECT nombre, email FROM ap_usuarios WHERE email=? AND password=?;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return nil }
        let nsEmail = email as NSString; let nsPass = password as NSString
        sqlite3_bind_text(stmt, 1, nsEmail.utf8String, -1, nil)
        sqlite3_bind_text(stmt, 2, nsPass.utf8String, -1, nil)
        guard sqlite3_step(stmt) == SQLITE_ROW else { return nil }
        return (String(cString: sqlite3_column_text(stmt, 0)),
                String(cString: sqlite3_column_text(stmt, 1)))
    }

    func userExists(email: String) -> Bool {
        let sql = "SELECT 1 FROM ap_usuarios WHERE email=?;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return false }
        let ns = email as NSString
        sqlite3_bind_text(stmt, 1, ns.utf8String, -1, nil)
        return sqlite3_step(stmt) == SQLITE_ROW
    }

    func getAllUsers() -> [(nombre: String, email: String)] {
        var list: [(nombre: String, email: String)] = []
        let sql = "SELECT nombre, email FROM ap_usuarios ORDER BY nombre;"
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { return list }
        while sqlite3_step(stmt) == SQLITE_ROW {
            list.append((String(cString: sqlite3_column_text(stmt, 0)),
                         String(cString: sqlite3_column_text(stmt, 1))))
        }
        return list
    }

    // MARK: - Stats helpers

    var totalCultivos: Int {
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, "SELECT COUNT(*) FROM ap_cultivos;", -1, &stmt, nil) == SQLITE_OK else { return 0 }
        return sqlite3_step(stmt) == SQLITE_ROW ? Int(sqlite3_column_int(stmt, 0)) : 0
    }

    var totalUsuarios: Int {
        var stmt: OpaquePointer?
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_prepare_v2(db, "SELECT COUNT(*) FROM ap_usuarios;", -1, &stmt, nil) == SQLITE_OK else { return 0 }
        return sqlite3_step(stmt) == SQLITE_ROW ? Int(sqlite3_column_int(stmt, 0)) : 0
    }
}
